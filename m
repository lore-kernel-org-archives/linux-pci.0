Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147150;
	b=PVrhcZVPZmgqYq0pyZDMsckR0k6l+REMRlUL9f4FvcNTGFb0OY7YRAGS3bOshoFVJXZQ
	 FX47UsGIjRkk/XIOsaIPHXPGV7+OXl3ZRM7PhIQU6PJ7yeBubsDles2W9aoNZYi2p0TP0
	 Kn0qV7ukLp/v2izxT6rYDVUYNYAnV0ovwDP94ylXWa20YYU1TkpUCi1B6aasHnQswY3+u
	 Bc5jWU5JwIR0kkowQXEaAFvipJT4bItUsVNPUH4s5xLBsUFxd27wTs6jDrdyCYZoPq5pR
	 Jm6wXmlOcDL7NX7tzGaztS9LqTDYm/rup//RHdLKR8tnACanqf0o2/1t40HD+8C2b0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147150;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=h3CJzDvZtPkxOpX6oV9lbYgTDYgHzSljHPDCodAN+MA=;
	b=s5/YPm1vtm2PwXtqCF+Jxq8sUiGI6XjcLq4bwGdJpB137r08MQUbEGaYLlN6LXwriw9Y
	 Zx+0S0kVVG2Ql0HxTc6Xwe8sSv3oW13/KHP0Fx2On6B+u96Pc0RAZxSGyrjuCcEu5wBpj
	 YRAOepfJ/UbT6GWpms3itS3EANIxXtkFwpaLqJjL/+N8e4JbgNbw5NeoAGW4LbigDl8w2
	 uTU6ZWVsVAxbBdCKNqOcTlSh8fHMXf5axH8vgeQU9ggSdlWU9j/9lZpnDuXd9NndR9bCK
	 uC/bWpMMTFSKnMW8hC7I/jHv8NYgXwlIeg5MJN+iqiqEIikRk2JSa/yquZTIa640ubw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=belway.ca;
	spf=pass smtp.mailfrom=belway.ca;
	dkim=pass header.d=belway.ca header.i=@belway.ca header.a=rsa-sha256 header.s=protonmail2 header.b="vw/Mp7ca";
	arc=none smtp.remote-ip=185.70.43.17
Received: from mail-4317.protonmail.ch (mail-4317.protonmail.ch [185.70.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44434606A32A
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 17:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44434606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=belway.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=belway.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=belway.ca header.i=@belway.ca header.a=rsa-sha256 header.s=protonmail2 header.b=vw/Mp7ca
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=belway.ca;
	s=protonmail2; t=1796147146; x=1796406346;
	bh=h3CJzDvZtPkxOpX6oV9lbYgTDYgHzSljHPDCodAN+MA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=vw/Mp7caMvdQihlYmPBA+mG0EZf0ocWDOCnYI2Kd3lEOr6xlKEunFKQcaUL1x2h8y
	 9YgZpiTMqqgT05PkpNy7rvKOEhQ8oMdjQ+rvpcGCVlx/IysGcRkWN9NNUBLdvjonAx
	 ZGIua42Ql6hL6Nin9PDeX/qU/SxOk0eQAPh5aiZS53quUHWFBsexjsfuA6tVkxQGnG
	 5u6rscm5uD/IokRSnTql8mGg2aCpUvI4VR8CGUetSkIjAwbFQecdmYL7ZfVkgvs31Q
	 c7qwdruWD80kh8ulZJGRTwueu+3fPAas8rZ+lTvUZwl2g1yeyKokJ5wGIeaB7uFBLU
	 EjGU04chVeUAA==
Date: Tue, 01 Dec 2026 17:45:42 +0000
To: Lukas Wunner <lukas@wunner.de>
From: Thomas Belway <thomas@belway.ca>
Cc: linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>, regressions@lists.linux.dev
Subject: Re: [REGRESSION] v7.3: boot hang in PCI enumeration on AMD EPYC Rome, with pcie_ports=native (ANFE unmask on 1022:148a?)
Message-ID: <d3y8iYKLUkXhUZOqYU6TSo8cGFQ16giDP20qvY9kiaCMRyknFpTm35qLO6nPQxkdKgY2wOYBV3N4rjNxyg9j22imqmDTFrYoBnNrVoZQBPY=@belway.ca>
In-Reply-To: <aw6pM41ZRPDSqHfi@wunner.de>
References: <a138596b-9ff2-4484-abd1-9c4784f0a106@belway.ca> <aw6pM41ZRPDSqHfi@wunner.de>
Feedback-ID: 19518080:user:proton
X-Pm-Message-ID: 210eac944820a460422eca1e2c20a23ddd635948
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

Hello there,

Wow, thanks for the reply! Not only did I test the patch to prove it
doesn't solve the problem, proving your theory becaues it went past
c9:00.0 but hangs at the next function c9:00.2... But I found that the
AER reporting option was under the NBIO tree - so I missed it when I
configured this bios. Setting this, the issue no longer occurs. So the
reason I set visibilty with the pcie_ports=3Dnative was solely because I
missed the bios option (or it was released in a bios update and I hadn't
checked since those updates).

With OS First, stock 7.3.6 and no pcie_ports=3Dnative:

- acpi PNP0A08:00: _OSC: platform does not support [LTR DPC]
- acpi PNP0A08:00: _OSC: OS now controls [PCIeHotplug SHPCHotplug PME
AER PCIeCapability]
- acpi PNP0A08:00: OS native features: SHPCHotplug+ PCIeHotplug+ PME+
AER+ DPC- LTR-
- pci 0000:c9:00.0: [1022:148a] type 00 class 0x130000 PCIe Endpoint
- pci 0000:c9:00.0: enabling Extended Tags
- pci 0000:c9:00.2: [1022:1498] type 00 class 0x108000 PCIe Endpoint
...

It boots normally. The ANFE unmask did happen: c9:00.0, c9:00.2 and the
other AMD functions now show AdvNonFatalErr- in CEMsk, and no AEr errors
have been logged.

So thank you for pointing out the issue ended up being PEBKAC haha.

Thanks,

Tom


-------- Original Message --------
On Tuesday, 12/01/26 at 06:02 Lukas Wunner <lukas@wunner.de> wrote:
On Tue, Dec 01, 2026 at 01:26:50AM +0000, Thomas Belway wrote:
> This is my first regression report so please let me know if it needs
> improvement.

Thanks for the report, you're doing great.  I apologize for the breakage.

> The firmware does not grant AER to the OS, so with pcie_ports=3Dnative th=
e
> kernel forces it:

Is there a BIOS knob that turns on native AER, or what's the reason why
"pcie_ports=3Dnative" must be used?  It would be interesting to know if
the same issue occurs with native AER if it's granted to the OS.

> I can test patches, for example an EARLY quirk setting no_aer_anfe for
> 1022:148a, or a revert of eddba19b8b5f on top of 7.3.y. Full serial
> excerpts of the three boots and the lspci output are available on request=
.

Below is a patch to set no_aer_anfe for 1022:148a.  Does it help?

It's unclear to me if this is a general problem with the PCIe Dummy Device
on AMD Rome or whether it's specific to the BIOS.  In the latter case,
a DMI quirk might be more appropriate.

-- >8 --

diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 1aa87a3ef9ed..fedfef06ab1b 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -2584,6 +2584,7 @@ static void quirk_no_aer_anfe(struct pci_dev *dev)
 =09dev->no_aer_anfe =3D 1;
 }
 DECLARE_PCI_FIXUP_EARLY(PCI_VENDOR_ID_APPLE, 0x1802, quirk_no_aer_anfe);
+DECLARE_PCI_FIXUP_EARLY(PCI_VENDOR_ID_AMD, 0x148a, quirk_no_aer_anfe);

 /*
  * Under some circumstances, AER is not linked with extended capabilities.

