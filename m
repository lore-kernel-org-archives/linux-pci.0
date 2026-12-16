Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384406;
	b=wqdIbgfp+b1V+5iG3aG4BYFQmCR0e0upWBhTcL6Z3EOo4tE1nuffaKPPDTmDgM+ayTwW
	 rTww/62MSBa87Y3cUDZPZBN/xsj7/hNl+OKcSEsPxCB02Xd75WwlSwWwfrCRvqpbQvyIL
	 q+mf6ZPeuN2UJAcxQkN2a5jIol1a+XvI45ynrqI2NKWTj5dT/oWeUpKFCQIHnClk8USJ6
	 4pciwYBZnB9+rZBt402lrMUcJie8b2uN1NP2kC0dVcLVeHYhtvUzZcbU4L2Bg9cpkGrBZ
	 n+ptP3v1N5G0Y/4ibOFWmXFLN8C0q8qFvudVtwRFOZaQ78AC48ZLKnmlkK5ymDs8pSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384406;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9O2PKVNmW/PA5xlO90dAEs7Pk1vn1Id6cbRLPbk41lQ=;
	b=e2ui1JGVSc5SP94icgMKTOg2aUsIAi/UD8pFPfzLAhFfMmaz8f3MKfz2ubYp1ZRTpk8a
	 X2yyIRewYgh06bUrYWBNrk8VaXsNDe8htA6X4zu0ppDYGVAcFE/93E38/oj1US8F79fZ+
	 mIDSNQgHquFKHv8KyoqCyxle9nhn6u94Koj1F4CmnfdCpmBzbMKXaqHxfgh5l35hec8Qa
	 BoPy1dhSC53y2tPRLzho/mCBFJpO16ohDcmbOcZ+wfXn9xC63V7GZDxeFgl+/VjmC+Lkc
	 Ku0IF4pMMkllpmKWsiSIIMAs5E9QjJsk6Awy2tbGO/pdTlk9QJO15okUK2tAHaSCpUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQpyntF+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D157606A327
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 01:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQpyntF+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F6A91F00936;
	Wed, 16 Dec 2026 01:26:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384406;
	bh=9O2PKVNmW/PA5xlO90dAEs7Pk1vn1Id6cbRLPbk41lQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=nQpyntF+QgGO1qFABN3NZZiSBOWxYXVSpCJzme4+g3H+BUtdiNDRrMvDlVDE+oBzq
	 3gIAD739x42AFnUZ3XGQv2OHsL0yikPkEVMlxK1um8piU296ni89DYwn6AFmf6ZmLR
	 KjA6nPfmluRcJ3hjEAqIj95SkM+fuq7tcCDB5d5wLERbNkQX6ifHY21qJVhY8Uvhu5
	 BHdLU/FhOvKcC/HIt65GSfK4y6yBxvKbkjyY7PI0gZwr7DuUhkP5enshA4/G8W3cTF
	 +sc40tatDVmCKFJ2qfPXgMRKeHOVCLzpIdM9XBmDtkRbwLzFaXz9NSwqVnlLScZkN8
	 HIRr+bhyZ+D6g==
Message-ID: <sashiko-outbox-271785@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 0/8] Rust VFIO PCI support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Simon Song" <xinmengs@nvidia.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261215012447.2730289-1-xinmengs@nvidia.com>
References: <20261215012447.2730289-1-xinmengs@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 01:26:45 +0000

Sashiko has finished reviewing this 8-patch series:

- Patches 1, 3-5, 7, and 8: no issues found.
- Patch 2 ("rust: vfio: add common VFIO device handling"): 1 potential
  issue (1 Low)
- Patch 6 ("rust: vfio: add PCI variant driver abstractions"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2 and 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215012447.2730=
289-1-xinmengs@nvidia.com
