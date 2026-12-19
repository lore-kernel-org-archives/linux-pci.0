Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797647199;
	b=iWulrZtcy1F5Tf0hTRqowfZuS5U63MbHvxbO/Nv2hehPhpYIW3vpomFFUSx0pXnnlq0/
	 B5CiYJ3xRf++mljxQpRNn3Axffd1UvlTwcfz1Sesz17BJ6a6AhzrDrMYVphFSymmRFCZu
	 BKHTDuJp1M5rZ8FgnDw2GFGB49iYEGkvAjY/FBvHTXG05tvkG6Qh61HSdSkB7i3UYH2Xp
	 6fCsxQYndbqOUe6HggxwkkDCbt6JSXbM92EapIvGbHL5UVQflEPUPcoHhrAAVKenPcNEr
	 sranA4rS0pIA4tWtaoE/H+3CjzLEvItoNyo4zwySpqrr4hSx6nqgRqeUp8U7EbxuaDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797647199;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=c1NVabS4wgTuhWiuKS2yJ2YHAY+b5ahNH8Kv35T03ow=;
	b=U8CztQdVuDWFRc86psSUXFDINxErWZ3G4M5MUnb73G9ToZdjLvvh5X4VIUMqsCKlGes1
	 nqjtbJ1HhDasJELLn3a8VD88iIVTRjZTlQEpqXD74hK6Sb3ix8yP3JJW/IoenbmhRc2Xo
	 lAt9V8PAdxgjUuZqniBOyWLxFM64y0EMAIQbR1IGcYs4N3HY4vguzdkJAqQ+aVCHDcqND
	 +mWbUUOetCUij35KaDvLu2uu9nlulO8uL9YWuMcf0VukM6aMvZ8Mns1dYmoH8O95R1klr
	 /sga+R3hrnxsHVq2A0ujBQ1gJAC+dzVmnomqc3ln3TL5RrxKzCWQ/JWf8OGDRMwPfLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	arc=none smtp.remote-ip=79.135.106.101
Received: from mail-106101.protonmail.ch (mail-106101.protonmail.ch [79.135.106.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0104B606A32D;
	Sat, 19 Dec 2026 02:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0104B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=2zkkzbxwjbfznmxybhwmpo7m4m.protonmail2; t=1797647196;
	x=1797906396; bh=c1NVabS4wgTuhWiuKS2yJ2YHAY+b5ahNH8Kv35T03ow=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=SzrwntzHR/oVHsXwqjiXinwwe76UQ0YiimJTYeRt+Y1MALv0sBu9i6VFFEU+SLgtF
	 JbRuNhzCg3EQVzYLsKTmUGwC5l9IkQ1iDwtjl80LUbN4YZWqSmTP3jZZTtre102KR8
	 oZyxvHT4RCntHJwlLR8Rsj8gRo8Wxce2+IAUw+765tSOzt+QPCPQM/vMkaO+jIA5wE
	 kBCIOLMdxtYP9kU1PoYVA5D3tUKWKyFj3xhG44X6CKw314xMWo8S/XIRmpY0py00cF
	 r2gwTgG+FbDIzTnSkTqDE0bUs/usjEhJVy3Tr/QBaIIYJgeewFSu0zzuXpRTIKm6yW
	 wbbsKDkxvLppQ==
Date: Sat, 19 Dec 2026 02:26:31 +0000
To: Sasha Levin <sashal@kernel.org>
From: "matt.doerr" <matt.doerr@proton.me>
Cc: "stable@vger.kernel.org" <stable@vger.kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>, "macro@orcam.me.uk" <macro@orcam.me.uk>, linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>
Subject: Re: Regression due to e9e726107170
Message-ID: <bafVqCK1ZPQe422W5dvLc12vPf6akL4PusHNGxSTkgDUxjCjStNhHgdASqMoVuwZir149ARFDVdltGozmaiykUt9ITRlLP1wenmwe7-6qyg=@proton.me>
In-Reply-To: <6ho4QYQPlVCl8-Z4kmYbtExxRMiv-a7UeOQYEtrwc4eoVFlGqZONPsLHww9eJQ7U21O4x2hZ-BENmqNnZkFkSh-1t28YtIcEPDHFIjA6Ndc=@proton.me>
References: <fspGJefcb1lIGeuOswT1bKIsloYOL0r-wtq3O1oIGggfjtvuhW1J-9EYjkxRWmU12W-BgDRKYNTyGoTZNHpPu0DFb0GaCLuYmaVMaUFey6o=@proton.me> <2026-12-14-1-daily-reply-0003@kernel.org> <6ho4QYQPlVCl8-Z4kmYbtExxRMiv-a7UeOQYEtrwc4eoVFlGqZONPsLHww9eJQ7U21O4x2hZ-BENmqNnZkFkSh-1t28YtIcEPDHFIjA6Ndc=@proton.me>
Feedback-ID: 241567555:user:proton
X-Pm-Message-ID: 19a1831664ff9658d11ac7029f9067327b96573a
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

I had some difficulties during my testing, partly because of the particular
hardware/ bug, partly self-inflicted. I had thought that the one-line chang=
e I
wrote in my original report was sufficient to side-step the issue on my
hardware, but it turns out that wasn't true. I am not sure which of my othe=
r
debugging related changes also contributed to "fixing" it, because I though=
t I
had properly cleaned up and narrowed down the diff to just that one-line
change, but apparently not. In any case, insufficient patching on my part l=
ooks
to be why I continued to have problems on v6.12.121. If I use the patch you
linked Sasha, and no other changes, I can boot (at least) v6.12.96, v6.12.1=
21,
v6.12.122, and v6.4.7-rc7 successfully.

https://lore.kernel.org/all/179543878283.1348.10115969159184460350@gmail.co=
m/

-Matthew

On Monday, December 14th, 2026 at 6:01 PM, matt.doerr <matt.doerr@proton.me=
> wrote:

> > Could you check that v7.4-rc7 hangs the same way on these machines, and=
 whether [2] fixes it?
>=20
> Yes I can confirm v7.4-rc7 hangs the same way. I applied the patch from [=
2] and then v7.4-rc7 does boot correctly.
>=20
> > That points at a second change between 6.12.96 and 6.12.121. Could you =
bisect that range with the write still commented out?
>=20
> Yes, I'll start bisecting that range
>=20
> [2] https://lore.kernel.org/all/179543878283.1348.10115969159184460350@gm=
ail.com/
>=20
> Thanks, Matthew
>=20
> On Monday, December 14th, 2026 at 3:09 PM, Sasha Levin <sashal@kernel.org=
> wrote:
>=20
> > > I can confirm that linux-image-6.12.95+deb13-amd64 works just fine,
> > > while linux-image-6.12.96+deb13-amd64 through at least
> > > linux-image-6.12.121+deb13-amd64 fail to boot.
> > [...]
> > > The issue starts with this patch: e9e726107170
> >
> > Thanks for bisecting this. The same change is in mainline as 72780f7964=
68
> > ("PCI: Always lift 2.5GT/s restriction in PCIe failed link retraining")=
, and
> > v7.4-rc7 still has it. It is already tracked upstream as a regression o=
n a
> > similar Intel PCH root port [1], and there is a proposed fix that resto=
res the
> > device allowlist [2], which has no maintainer reply yet. I'd rather tak=
e the
> > upstream fix on every stable tree than revert in 6.12 alone.
> >
> > Could you check that v7.4-rc7 hangs the same way on these machines, and=
 whether
> > [2] fixes it?
> >
> > > I tested v6.12.121 with the same `pcie_capability_write_word()` call
> > > commented out, however it fails to boot.
> >
> > That points at a second change between 6.12.96 and 6.12.121. Could you =
bisect
> > that range with the write still commented out?
> >
> > Adding linux-pci and Bjorn.
> >
> > [1] https://lore.kernel.org/all/CALJR0nehJ5+d7MrPk8rxkNmee_1L5FFsvuF+-s=
wK1nyJ7oJJ8A@mail.gmail.com/
> > [2] https://lore.kernel.org/all/179543878283.1348.10115969159184460350@=
gmail.com/
> >
> > --
> > Thanks,
> > Sasha
> >
