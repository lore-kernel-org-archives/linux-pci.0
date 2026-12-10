Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917186;
	b=n4JKBh8FoBGMWhGcI8s4u1nmhyt/PNDGLfAeNYcxG865LhYdhNVulrZeRsGB/gTjgEw0
	 9aJZghyzVW8fUIxWilse3aQVGctFHkm+SvmrtRnfWeYxJmtaXgbzuHlhqEGUOCyUs4R4t
	 Ee0tdq0WOeh/8pj3/I8BE+AC2/qmKTc91dpoyHvndy1mGpswn/YtMNqGQvOzuyJQPwTGP
	 KzSXQx6G3fDItBhf1PnYPMpVkdi7D6V3xo4UIDnaeD8ZKAm6xVuTrVdrszwj2LvBnKZ1U
	 IndHeMg5tmKLH/cucdIwy5yVTsmDKjdTHLi9Doa0wKMiLhyTvYEs6QhqvQSai9BxtIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917186;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=r2KanA20CgU8sVXrg1gYNU6ZoocnoEkF/jEUnTqdTEg=;
	b=ZyYHbpfxU9//UscX4XRGveAEnCleIhprH/KqYwFn/Kdj0Y6av6+RFObRjtQoyR1WIeIL
	 hAx+CDTVXQXsdgKJ68JPk6SxUqDbF5g9KbAIjR8irGp4bMHg0u3GnVnXnKRR2vrdb2kVL
	 P9qjFe8tim1v8Ef1BLctTy166QqosbEJkz9NwhMsPS9kEO4bYU9Be+/vHSINBcy50NEF+
	 Tmb1fRMABG5EeFtYYXbvNEXa0QkpdJgB9c1zoATW6siZQBO9TDfQ304BKIRSCANhkNc0z
	 xkOgzNpYfJrP4fvNPHQNW67U2C44y2JwsLiivXUi2ljIAHANIHHPgC1yQggIFLi+Erw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y5d1F6aq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F98606A331;
	Thu, 10 Dec 2026 15:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y5d1F6aq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C412F1F00936;
	Thu, 10 Dec 2026 15:39:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917186;
	bh=r2KanA20CgU8sVXrg1gYNU6ZoocnoEkF/jEUnTqdTEg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Y5d1F6aq+M3P0guqFnK/qCGiNo/arsRJ+SbrLWZiZ8Pu49XDvWE2b03pbq1QOCn4u
	 HIobmfPx2VRN12HaeU6fFxmhjszpT3kjg4jg8zITzcsguuAdp3st5LRauuBXO6Z2UL
	 pJN1h1HHX55y6RyqOzPluDBpXOVNmINIKA6FlCyHC1K5b/kiDviFZM5Dj6XGJv597F
	 Xtn24EqK6dZRy3+5j50DEqjnL6LFxocAOzZ/DnGWAFY8hErYPJEhYYhMqy6TayARTL
	 dmmi+EdlcM1YsXeRUpVPTNZ0f9GDLnKRAkWvVxZicba19Ckt7DMw6U6+NaTQUf7Op7
	 jyKTYVCuJ2+rw==
Date: Thu, 10 Dec 2026 16:39:41 +0100
From: Niklas Cassel <cassel@kernel.org>
To: Koichiro Den <den@valinux.co.jp>
Cc: Marek Vasut <marek.vasut@mailbox.org>, Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH] PCI: rcar-gen4: Set SRIS mode in
 rcar_gen4_pcie_common_init()
Message-ID: <axrHvYDBp17gAlAj@ryzen>
References: <20261129154135.277882-1-marek.vasut+renesas@mailbox.org>
 <aw0wuZd7GEyuH6R1@z790sl>
 <acc0d399-cb0f-4dc0-833f-ec64315266aa@mailbox.org>
 <aw_hWjIxZp3WoNhw@z790sl>
 <axGea-ozOExpmTNX@ryzen>
 <axIRrVqGQm2I_23s@z790sl>
 <axWLuOpgjLf9doYu@ryzen>
 <axbMAG2k7YQGx-h3@z790sl>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axbMAG2k7YQGx-h3@z790sl>

Hello Koichiro,

On Tue, Dec 08, 2026 at 10:52:56AM +0900, Koichiro Den wrote:
> On Sun, Dec 06, 2026 at 05:22:16PM +0100, Niklas Cassel wrote:

(snip)

> What I can tell for sure is that Section 104.2.330 of the S4 UM calls
> app_sris_mode=0 "non-SRIS mode", while Figure 104.5 says to set the bit for both
> SRIS and SRNS. That's just what I was getting at in (a) above.
> Even if "SRIS/SRNS" in Figure 104.5 is a typo for "SRIS", I couldn't tell from
> the UM whether leaving APP_SRIS_MODE clear is enough with two independent,
> unspread clocks.

Looking at the DWC databook 5.96a,
3.21 Separate Refclk Independent SSC (SRIS)

app_sris_mode is an input pin to the DWC core.

The databook does use the terms "SRIS" and "non-SRIS modes"
(controller by app_sris_mode), which makes sense.

But, at least to me, it seems very weird that the S4 UM says that
app_sris_mode should be set when running in SRNS clocking scheme.


Kind regards,
Niklas
