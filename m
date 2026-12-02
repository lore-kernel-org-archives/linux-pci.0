Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182259;
	b=qDB/WK1+Bms/nuH7S+eiVcmYKeQdDu/Qrdj8LHKp1tqQcpiOXLVDqGaqL8B2pzbBaQwo
	 Qbxb2oZI8gCA+0NuJ4vk+csoaIdk2iNh82kc2P/wlgdNa3pmGPoOIuO10YMqhV+cGFuEc
	 Bbc9Xa4nlSgoiWfiTAENOI4vJ2v3rIvPuxo2cervXYHvzXC/x2vI+lquAgXIuUKeacDwn
	 nvSxR6kUM7ppblJfZjwpja2Enu8q8+ga0CThXLn0QrZzj+KKUi9A3ncNMPhhlvBkJ50Z/
	 pdOLkiTmvOYTQU9CWiiUY0pNu/8YgneTBPu0gRNtBaT5r6JfnHyL03uANCoRGjvUX7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182259;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=rvVejJfm7D6wvYi05d8JLhzEQaiQ7q0IcodGSuqdfn8=;
	b=M453CNkAUfTQP7mfS9MX6x6nR6Pox7RB6DeWoJncUBuDAdd8YlxTrUFmr02FRaMJXahT
	 vpUHnP38R3UOqFQo0qHo35AcazOcunGtgEQ6nraY0DDhaG+mOs9skNYgjzDHuxrOSwvDC
	 ilAcxLiu2PQBPxRMGb1c8rBzBZO8+Pfj8kcS/nRXCXo95+Hbjo+Jx7zfE6KDil2dIhZ2w
	 HWbktr27ZMXaGYfqMF0KL7c5pZaF1arn4fq+HbtOn8XJi4FDD7nNrQ6xRq1fwGldFJJi+
	 Zvq6b+8x9c9HGcfWVFgtZlMTRpETXhhKDU+Uzf6R33R8niPR4kleHvxveCrQhME+r1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCC7wWxA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9EB606A31A
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 03:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCC7wWxA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE1AA1F00893;
	Wed,  2 Dec 2026 03:30:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796182258;
	bh=rvVejJfm7D6wvYi05d8JLhzEQaiQ7q0IcodGSuqdfn8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PCC7wWxAcytfstPSJTEOxGk3ejX2ODKoZWannOOR4Sd6vDFO/CmHwRaPFWmRZAMm1
	 UEHsCKFBF6o1TqTjhAMGTRD6Dv/38n17e1YO8WC9bCDmhu3BpKRBCnfPrc2+b+1nMo
	 tHlo5hi01ay3PFe8gXnj7WKd8dN+HjLjRxHUbMHOFlzTYtAxbk8Nji7Syk/XDCqRVE
	 hWiwAHnwkcTfqtia13sPnqtGjGyjllbLCMr8K0HEy7+AV+pCocphZPoydeMHq6E9sJ
	 EmDmp5w3kXxovGBpeGRpfvY7dJfzoPKA7NsEIkZ4BdYc8lBg3qnqcP/215w2VG+Cl/
	 x7K8cIt3BA2KQ==
Message-ID: <sashiko-outbox-244784@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI/AER: Keep ANFE masked on Dell Pro Precision 9 R2
Reply-To: sashiko-reviews@lists.linux.dev
To: "ChunAn Wu" <an.wu@canonical.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261202032740.123728-1-an.wu@canonical.com>
References: <20261202032740.123728-1-an.wu@canonical.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 03:30:58 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

> Since commit eddba19b8b5f ("PCI/AER: Support Advisory Non-Fatal
> Errors"), pci_aer_init() unmasks Advisory Non-Fatal Errors (ANFE) on
> devices with native AER.
>=20
> On the Dell Pro Precision 9 R2 PW9R2275, enumeration reads absent devices
> behind some bridges, such as the PLDA PCIe-to-PCI bridge in front of the
> BMC VGA device and the PCIe switch in front of an AMD GPU.  The bridge
> returns a UR completion and, with ANFE unmasked, also signals the error
> through Firmware First.  The firmware reports it as a fatal error even
> though the hardware severity is non-fatal (bit 20 of the Uncorrectable
> Error Severity register is clear).  The kernel then resets the Root Port,
> the devices behind it lose their configuration, recovery fails, and the
> VGA or the GPU becomes inaccessible.  Kernels before v7.3 are not
> affected.
>=20
> Set no_aer_anfe with an early fixup, as done for the Apple T2 Secure
> Enclave in commit 7209846a169f ("PCI/AER: Keep ANFE masked on Apple T2
> Secure Enclave"), so that pci_aer_init() leaves ANFE masked.  Restrict
> it to this system with a DMI match because the problem comes from the
> platform firmware.  Limiting it to the devices seen so far is not enough,
> since any device that returns a UR for an absent function triggers it.
>=20
> Fixes: eddba19b8b5f ("PCI/AER: Support Advisory Non-Fatal Errors")
> Cc: stable@vger.kernel.org
> Signed-off-by: ChunAn Wu <an.wu@canonical.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202032740.1237=
28-1-an.wu@canonical.com?part=3D1
