Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665345;
	b=AdeqtTiqUmGA6p/fdNnPCGx7qhJzXKY/Tih+2REtgD6nSdziXuvlqMsdDCgxPuMJ+Zdi
	 xEL2sWQKcQTfsOm5yLYJPtcCRcC99dChFbKEIUvMF5le6uoEZV6x9yWZVErAsDroYE5Q6
	 siAYIR7jmEVZBuGiv4VxxpKboaLzCdrlHEjB/kIdKppSejEIAZhq+AOhkIBkYvr84QAnt
	 KesVkV1i7Luh+crw+fLAQBfe/A73E0mjoCyD0zw+LXLiBZ51vjJbJM6MKllExsiRjgZHn
	 MBhpfvDRQQ+qYfU6trhkZa6qF79eVepP9DCvnQIHX4CDCVTj/OcigQe4IrpA7O6HK7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665345;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X7SnlIFPqlmqQ48ATpUFXdPOytcMrj5/LnUq3310v5w=;
	b=0qMXVzSNlTWezrI57w/sXXdmzwj3VKLulP5wO7UCrZSIeWeRKd0NN1BVLA3JNBrbyvnL
	 y71qKg+LMlRMzwpKOvUybPlnqhsl7OiqxUqyGRrdYd2/xjmMzcHJrGuww2fdexWcIpcb1
	 qr/O2bB6fAiXs49mdy8TA8JBXt3G1WOTNrFPjLnLM7kR9LhXEtcFf/g21jn/L3Py1paQV
	 ycl91UbvmS3WnSi5gsOIvPpSb2E1CRIts64wbFb+kUD4T5Kbc66Y9HHVVvWZLH3IOtpKX
	 4jM8Jp9v56H9FNxEOMBVqBGbebLnMpkqbFyy3JAwoscsC34ju0ue2MG2swalwQvuDfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rhe3bcPZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54937606A32F
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 07:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rhe3bcPZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD8381F000DA;
	Sat, 19 Dec 2026 07:29:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797665345;
	bh=X7SnlIFPqlmqQ48ATpUFXdPOytcMrj5/LnUq3310v5w=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Rhe3bcPZkZ/hj+ojppcIHRGA7VEl52xVuLefEvl4BEQ1FayCluR8gizF9cSUOQo7i
	 UbNJ9YsEtbzJPAccjxAydtlLhdt34uEq8QCWKj/6jH2Owb95bnFmBZoYi8Xqrrhidl
	 4O3Nct7d83/SG+ZIK5hjyyY0RiDPkSaGJbgeXMaKoQ23wI5pohpe5M1DE0UBRp7A2X
	 Erpc0X7pa9iM3tTROnAj85joUnRifUO8uGMte6D9yxlziwOLyVcq+hv/3fDZZ3Z9IZ
	 MyYkp1pJP2SWWWlzin8jYj2qk/DSy3AoM4dkx8NGOegysrBQ/R/uLLtUO13rggjp95
	 0cTw37WrYWXOg==
Message-ID: <sashiko-outbox-279180@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/9] PCI/IOV: Enable 10-Bit Tag support for PCIe VFs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hpaC1DaGllbihDQykgQ2hpZW4=?= <cchihchien@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261218072840.122022-8-cchihchien@google.com>
References: <20261218072840.122022-1-cchihchien@google.com>
 <20261218072840.122022-8-cchihchien@google.com>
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
Date: Sat, 19 Dec 2026 07:29:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] PCI/IOV: kernel-parameters.txt misstates VF firmware 10-Bit Tag
  preservation
- [Low] PCI/IOV: commit message falsely links iov->ctrl sync to
  pcie_req_tag_enabled()
--

commit ac745548b12fc67a5802c48e53493ea330d330bb
Author: Chih-Chien(CC) Chien <cchihchien@google.com>

PCI/IOV: Enable 10-Bit Tag support for PCIe VFs

This commit enables VF 10-Bit Tag Requester in sriov_enable() when
pci=3Dpcie_tag_bits=3D10 is set on eligible Endpoints, keeps iov->ctrl in s=
ync
with hardware, and updates the kernel-parameters.txt entry for
pcie_tag_bits=3D.

> Re-read PCI_SRIOV_CTRL after writing when 10-bit Tags were requested so
> iov->ctrl stays in sync with hardware (keeping pcie_req_tag_enabled() and
> sriov_restore_state() accurate).

[Severity: Low]
Does syncing iov->ctrl actually affect pcie_req_tag_enabled()?

pcie_req_tag_enabled() returns dev->req_tag_bits without reading
iov->ctrl, and for VFs pcie_read_req_tag_bits() populates it by reading
PCI_SRIOV_CTRL directly from config space.  Syncing iov->ctrl keeps
sriov_restore_state() accurate, not pcie_req_tag_enabled().

[ ... ]

> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentat=
ion/admin-guide/kernel-parameters.txt
> index 7b8b01510ef50..0120840e12662 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -5186,12 +5186,13 @@ Kernel parameters
>  		pcie_tag_bits=3DN	Tag size the kernel sets on PCIe
>  				Requesters (8 or 10; default 8).  Explicitly
>  				setting 8 clears 10-Bit Tag Requester Enable
> -				on all devices, so peer-to-peer DMA works
> -				between any pair of devices.  10 sets it on
> -				Endpoints that support it, below a Root Port
> -				that supports 10-Bit Tag Completer.  Without
> -				this option, the kernel does not enable 10-Bit
> -				Tags and leaves firmware settings as they are.
> +				on all devices and VFs, so peer-to-peer DMA
> +				works between any pair of devices.  10 sets it
> +				on Endpoints and VFs that support it, below a
> +				Root Port that supports 10-Bit Tag Completer.
> +				Without this option, the kernel does not enable
> +				10-Bit Tags and leaves firmware settings as
> +				they are.

[Severity: Low]
Is the final sentence accurate for VFs when pcie_tag_bits=3D is omitted?

Unlike pci_configure_tags() for non-VF devices, sriov_init()
unconditionally clears PCI_SRIOV_CTRL (preserving only
PCI_SRIOV_CTRL_ARI), and sriov_enable() clears
PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN whenever pcie_tag_bits !=3D 10 without
checking pcie_tag_bits_override.

For VFs, omitting the option behaves the same as pcie_tag_bits=3D8, so this
entry could clarify that VF 10-Bit Tag Requester Enable is always cleared
unless pcie_tag_bits=3D10 is set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218072840.1220=
22-1-cchihchien@google.com?part=3D7
