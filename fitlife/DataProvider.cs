using fitlife;
using System;
using System.Collections.Generic;
using System.IO;
using System.Web.Hosting;

public class DataProvider
{
    private static string KorisnikPath = HostingEnvironment.MapPath("~/App_Data/Korisnik.txt");
    private static string TreningPath = HostingEnvironment.MapPath("~/App_Data/Trening.txt");
    private static string IshfanaPath = HostingEnvironment.MapPath("~/App_Data/Ishrana.txt");

    // ========== KORISNICI ==========
    public static List<Korisnik> UcitajKorisnike()
    {
        var lista = new List<Korisnik>();
        if (!File.Exists(KorisnikPath)) return lista;
        foreach (var line in File.ReadAllLines(KorisnikPath))
        {
            if (string.IsNullOrWhiteSpace(line)) continue;
            var d = line.Split('|');
            if (d.Length < 10) continue;
            lista.Add(new Korisnik
            {
                ID = int.Parse(d[0]),
                Ime = d[1],
                Prezime = d[2],
                KorisnickoIme = d[3],
                Lozinka = d[4],
                Pol = d[5],
                Godine = int.Parse(d[6]),
                Visina = double.Parse(d[7]),
                Tezina = double.Parse(d[8]),
                Cilj = d[9]
            });
        }
        return lista;
    }

    public static void DodajKorisnika(Korisnik k)
    {
        var svi = UcitajKorisnike();
        k.ID = svi.Count > 0 ? svi[svi.Count - 1].ID + 1 : 1;
        File.AppendAllText(KorisnikPath, $"{k.ID}|{k.Ime}|{k.Prezime}|{k.KorisnickoIme}|{k.Lozinka}|{k.Pol}|{k.Godine}|{k.Visina}|{k.Tezina}|{k.Cilj}{Environment.NewLine}");
    }

    public static void UpdateKorisnik(Korisnik izmenjeni)
    {
        var svi = UcitajKorisnike();
        for (int i = 0; i < svi.Count; i++)
            if (svi[i].ID == izmenjeni.ID) svi[i] = izmenjeni;
        SacuvajKorisnike(svi);
    }

    public static void ObrisiKorisnika(int id)
    {
        var svi = UcitajKorisnike();
        svi.RemoveAll(k => k.ID == id);
        SacuvajKorisnike(svi);
    }

    private static void SacuvajKorisnike(List<Korisnik> lista)
    {
        var linije = new List<string>();
        foreach (var k in lista)
            linije.Add($"{k.ID}|{k.Ime}|{k.Prezime}|{k.KorisnickoIme}|{k.Lozinka}|{k.Pol}|{k.Godine}|{k.Visina}|{k.Tezina}|{k.Cilj}");
        File.WriteAllLines(KorisnikPath, linije);
    }

    // ========== TRENINZI ==========
    public static List<Trening> UcitajTreninge(string naziv = "", string kategorija = "")
    {
        var lista = new List<Trening>();
        if (!File.Exists(TreningPath)) return lista;
        foreach (var line in File.ReadAllLines(TreningPath))
        {
            if (string.IsNullOrWhiteSpace(line)) continue;
            var d = line.Split('|');
            if (d.Length < 5) continue;
            var t = new Trening
            {
                ID = int.Parse(d[0]),
                Naziv = d[1],
                Kategorija = d[2],
                Tezina = d[3],
                Opis = d[4]
            };
            if (!string.IsNullOrEmpty(naziv) && !t.Naziv.ToLower().Contains(naziv.ToLower())) continue;
            if (!string.IsNullOrEmpty(kategorija) && t.Kategorija != kategorija) continue;
            lista.Add(t);
        }
        return lista;
    }

    // ========== ISHRANA ==========
    public static List<IshranaModel> UcitajIshranu(string naziv = "", string tip = "")
    {
        var lista = new List<IshranaModel>();
        if (!File.Exists(IshfanaPath)) return lista;
        foreach (var line in File.ReadAllLines(IshfanaPath))
        {
            if (string.IsNullOrWhiteSpace(line)) continue;
            var d = line.Split('|');
            if (d.Length < 5) continue;
            var ish = new IshranaModel
            {
                ID = int.Parse(d[0]),
                NazivObroka = d[1],
                TipIshrane = d[2],
                Obrok = d[3],
                Kalorije = int.Parse(d[4])
            };
            if (!string.IsNullOrEmpty(naziv) && !ish.NazivObroka.ToLower().Contains(naziv.ToLower())) continue;
            if (!string.IsNullOrEmpty(tip) && ish.TipIshrane != tip) continue;
            lista.Add(ish);
        }
        return lista;
    }

    public static Korisnik Login(string korisnickoIme, string lozinka)
    {
        var svi = UcitajKorisnike();
        return svi.Find(k => k.KorisnickoIme == korisnickoIme && k.Lozinka == lozinka);
    }

    //TRENING 
    public static List<string> UcitajKategorijetreninga()
    {
        var kategorije = new List<string>();
        foreach (var t in UcitajTreninge())
        {
            if (!kategorije.Contains(t.Kategorija))
                kategorije.Add(t.Kategorija);
        }
        return kategorije;
    }

    public static List<string> UcitajTipoveIshrane()
    {
        var tipovi = new List<string>();
        foreach (var i in UcitajIshranu())
        {
            if (!tipovi.Contains(i.TipIshrane))
                tipovi.Add(i.TipIshrane);
        }
        return tipovi;
    }
}