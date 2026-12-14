Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263206;
	b=PFPPUDJ8uUv7jlQWOscimar+h7fVFxcV9YzTfyIFvLrMb7EHpLmgdp8ICQIMRG1s5XaJ
	 1iSYQ1M3Y9AL78kW77WKhrrjxW6yn38AqeBBEd19DOR41U+71Y+VnputOIdcbFO+SHUke
	 639TMK5FNtG6Bowjjp0ClHNsBbjXP2+h0TYM7PuS21V+5SS7Q1v2LrvVCbsu6cVG3ybNE
	 IT4rrPZsvp4McCXLPA9TJzfFNLidjCEvbMCxKNiNmSz92JJuRCvxYFgZlgKUhPdi0QWUj
	 uRxlwiY1q5uowBlooXc8b7/NPAw3PTvfdTgSdNO+30G6lJbTRNrKE3scSPxamUNNjtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263206;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type;
	bh=FU5I4GCGGCeavKNMW+NadDTiHf6aAOOynV6eNwQwTtU=;
	b=mxnimXiwk+dEWmmlg/xl4qpfbnhc2ymYlhuoeO351IrQ+kmgzS5RM4VbLrGgKBSpNfGw
	 3/84EnebU5MwRvDYYKfpZxzCtQvdqvBpz2P6edR5rT+QWNQvH3xTuwK4DoQGlSaFgwlNb
	 vsmGozM/U2Y/fy2YK+14D+h/rb+k9wYsZpjtXdxgH2sN+E2kp+6K/LFDrSh6Yq/I1Fb8I
	 0IddWaAghNCO2Pa9CptmNuyZ4Q6Rkk9akzXZfMbs7wbbh98/MCpmU1vd7emEV4YvjZZKN
	 ypd+gr14gShJAv+qM08AtrS9zE/ci32hyIfbgbZaZCydQ56iQFhJQmfL6Sa+IiN8ChQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=prophecytech.org;
	spf=pass smtp.mailfrom=prophecytech.org;
	dkim=pass header.d=prophecytech.org header.i=@prophecytech.org header.a=rsa-sha256 header.s=protonmail2 header.b=lOtlKqeB;
	arc=none smtp.remote-ip=185.70.43.96
Received: from mail-4396.protonmail.ch (mail-4396.protonmail.ch [185.70.43.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E767606A32C
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 15:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E767606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=prophecytech.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=prophecytech.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=prophecytech.org header.i=@prophecytech.org header.a=rsa-sha256 header.s=protonmail2 header.b=lOtlKqeB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=prophecytech.org;
	s=protonmail2; t=1797263193; x=1797522393;
	bh=FU5I4GCGGCeavKNMW+NadDTiHf6aAOOynV6eNwQwTtU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=lOtlKqeB9/8WQq/p13xeTimfw20Vj4kYKkXDOZ38RYyXvi4xyUt97Mvq6S48m6hoN
	 MToVxobSHid5gYu89kByHVm6dCMxke/nA7WXgSw4kzcyMNCRJTMPzEpY/NDw2gmVJw
	 p9ixJvUD48KZ/tOfDD97poAkHH3Z0TdkerfS6Y20oNuLfzrEV7lLf5sdrYTYdNhkru
	 9fziPGU9unsL1fFvFjJHSdc4YVUAmxOs5QKbcLIVHTmqk4s+UCIxvVCxnhjLqlY1dJ
	 N4jdqQl/E8hf2ts16PUWp5KHn1uw+hFo8oegRqHgeOWzo2iWxOu+M5TRnMKU7Ogg12
	 KN2Y9z9f7pv+g==
Date: Mon, 14 Dec 2026 15:46:25 +0000
To: Bjorn Helgaas <helgaas@kernel.org>
From: Daniel Walker <daniel@prophecytech.org>
Cc: "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>, Bjorn Helgaas <bhelgaas@google.com>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Lukas Wunner <lukas@wunner.de>, "Maciej W. Rozycki" <macro@orcam.me.uk>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [REGRESSION] 7.3: NVIDIA dGPU BAR1 enumerates at 256 MiB instead of ReBAR size on Lenovo Legion 5 Pro Gen 7 (Alder Lake PEG 8086:460d); state persists across warm reboot
Message-ID: <NDNktz1AKq7HBowBVQKaDglTkShXDUXucz_Kn2owZID07aR_jSiXOP1oDwmM-tZAdTUnrVwO5J_h4ewpdTuMQwBFht1XII2mxMiLBUMNDYc=@prophecytech.org>
In-Reply-To: <20261206235501.GA1296680@bhelgaas>
References: <20261206235501.GA1296680@bhelgaas>
Feedback-ID: 123246021:user:proton
X-Pm-Message-ID: f96cef9d41819676387134e7e2e3009ad639283d
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha512; boundary="------98215b9a3c1efe18cdfd709fe994e9dc70753548e1b10b825cd4b9999399bca0"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------98215b9a3c1efe18cdfd709fe994e9dc70753548e1b10b825cd4b9999399bca0
Content-Type: multipart/mixed;boundary=---------------------f1538143f85a4eddeba99a596a9cef18

-----------------------f1538143f85a4eddeba99a596a9cef18
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

Agreed, the GPU isn't behaving well here. My guess is the 2.5 GT/s
retrain resets it, so it answers with power-on defaults until its own
init finishes. Linux never writes the ReBAR control; it goes from 0x801
to 0xc01 by itself.

The quirk also reads the device too early, though. PCIe r6.0 sec 6.6.1
says to wait 100 ms after link training before config requests below a
port faster than 5 GT/s. Here the first read comes ~30 ms after the
retrain. Before ff8a969f7dc8, the timeouts on the empty 00:1d.0 port
hid that.

Would you take a 100 ms wait after a successful retrain in
pcie_failed_link_retrain()? With that wait, 10 of 10 test boots were
good, and I've used it as my daily kernel since Dec 3. Happy to test a
patch.

Daniel



On Sunday, December 6th, 2026 at 3:55 PM, Bjorn Helgaas <helgaas@kernel.or=
g> wrote:

> On Fri, Dec 04, 2026 at 12:49:28AM +0000, Daniel Walker wrote:
> > #regzbot introduced: ff8a969f7dc8
> > #regzbot title: PCI: Legion 5 Pro Gen 7 dGPU BAR1 sized at 256 MiB sin=
ce empty-port Target Speed quirk skip removed an incidental 2 s delay
> >
> > Hi,
> >
> > Follow-up with a cause and a tested workaround. Two corrections to my
> > report first:
> >
> > - The range "v7.2..v7.3" was wrong. Mainline v7.3 is not affected as
> >   far as I can tell; the failing kernels are the stable releases that
> >   carry this backport:
> >
> >     ff8a969f7dc8 ("PCI: Skip Target Speed quirk on clamped ports
> >     with no link")
> >     linux-7.3.y:  6ef8cc5c3441, first in 7.3.4
> >     linux-6.18.y: a3048a0145db, first in 6.18.63
> >
> > - I said the timing around the GPU port looked the same on good and
> >   bad kernels. That came from journald receive timestamps, which
> >   compress early boot. The real kernel timestamps differ by ~2 s.
> >
> > The commit itself looks correct. What it changed on this machine is
> > how long the kernel waits before it first reads the GPU. With the
> > real timestamps (7.2.15 vs 7.3.4, representative boots):
> >
> >   7.2.15:
> >     0.5518  00:01.0: removing 2.5GT/s downstream link speed restrictio=
n
> >     0.5788  00:1d.0: removing 2.5GT/s downstream link speed restrictio=
n
> >     1.5788  00:1d.0: retraining failed
> >     2.5828  01:00.0: [10de:25e0] ...
> >     2.5828  01:00.0: BAR 1 [mem 0x00000000-0xffffffff 64bit pref]
> >
> >   7.3.4:
> >     0.5341  00:01.0: removing 2.5GT/s downstream link speed restrictio=
n
> >     0.5641  01:00.0: [10de:25e0] ...
> >     0.5642  01:00.0: BAR 1 [mem 0x00000000-0x0fffffff 64bit pref]
> >
> > 00:1d.0 is an empty PCH root port that happens to be scanned between
> > the GPU's root port 00:01.0 and the GPU at 01:00.0. Its two 1 s
> > retrain timeouts gave the GPU about 2 s after its own link retrain
> > before the first config read. With the commit, the read comes ~30 ms
> > after the retrain. Across my journal, every kernel without the commit
> > (7.2.9..7.2.15, ~30 boots) was good; 7.3.4 was bad on 5 of 6 boots,
> > and 6.18.63 was bad once.
> >
> > The GPU changes its own ReBAR size during that window. With an
> > instrumented 7.3.4 (diagnostic reads only, no writes to the GPU's
> > ReBAR control):
> >
> > - The first readable ReBAR control for BAR 1 after the 2.5 GT/s
> >   retrain was 0x00000801 (256 MiB). On a failing boot it was still
> >   0x00000801 at BAR sizing, and the sizing mask agreed (low
> >   0xf000000c, high 0xffffffff).
> > - With only 6ef8cc5c3441 reverted, the first readable value was
> >   again 0x00000801, but it read 0x00000c01 (4 GiB) just before
> >   sizing, after the 00:1d.0 timeouts. Linux did not write it.
> >
> > So the endpoint (or its firmware) moves from the 256 MiB default to
> > the 4 GiB size some time after the link comes up, and 7.3.4 sizes
> > BAR 1 before that happens.
> =


> I don't have any ideas, but this doesn't sound right to me.  I don't
> think it's legit for a device to autonomously change its BAR size
> after it starts responding to config accesses.
> =


-----------------------f1538143f85a4eddeba99a596a9cef18--

--------98215b9a3c1efe18cdfd709fe994e9dc70753548e1b10b825cd4b9999399bca0
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0FgmsgD0QJEIxG5w4adFS3RRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmfBTQ+mb/2F9PGi0Qr6l1g5cI+thIHbHFhZnzxn
yGXO2BYhBKmw+ejqL4ahTyV+vYxG5w4adFS3AADMngEArFYjKAjKFtHYHl5M
UwRk7Xz2opQOzcnclqeAN7LoP/8BAO+xQemsTqm8XX6Jy6j0iXij+DzMX3hB
+XsgZH7ivMED
=FmUt
-----END PGP SIGNATURE-----


--------98215b9a3c1efe18cdfd709fe994e9dc70753548e1b10b825cd4b9999399bca0--

