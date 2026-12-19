Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665342;
	b=d/IGSoIuaVuh0VWR6C/yJ8sG4P+8S31XVc7vPZmskyvplsMsOkd0ZZSseMal0f+4o+yA
	 1s4lhGLSTQeB7OquMJOVkt2j2OC7exLp2mzO++G9k/aDBkTIDjyQ9gYTjA8gq8tzb5u5R
	 YgT7fs3d4cjCuKYLzep7V+7+0WwAC8MILWX6uyBMqeUdxxA90FwXmFMxipex05WK1GZxf
	 kIEImfpII4is34w4y97nZ0a85zM2aovYg7/EkmrhTbLy/55ElCzjwHIctLwhzgdzhej6T
	 DOa9sihV2LRgfMPZeE+AQ/oPs4tXJ28lvjKUREwHDlMP+mxEHuIBs2Ul6M6ZbPaLz3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665342;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yTHONnvtL2IAtz2UM3sNJxyP+1mFtqCyz1JDJPaBn5Q=;
	b=UWpZZ3x/lhbnk5rPX29GB461tzF9K8Rfc1LBaXDOFLi6vhmXRHmb5jAXHaY49PiLE1vE
	 zVXJ9a43Cv9Snh56fucmpGvg4baWGNPYqHFIjyoZHLcO+yfo/WfTxR/RqYISAZjmQ459B
	 Acb6Z8aa1KNlGkOg/fgjCv/SYprJgjcMjHc16sMUbbMYcYOVDj6wryLd/JPSfKx99eB6p
	 U8t1+RHk3CMWomuwj+hTBfVI8n/oczeYdx35B/OoOeWwTCOugSL+xMGSwK6+3GnNrDOHv
	 dITF8/+/V31t1cF7xGm8yOoAjaD3aQRJtq7U7uAiYRTx8B65WEfoD4jkQMGO0ZevNHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIm65t5M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A502606A32F
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 07:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIm65t5M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D72BF1F000D9;
	Sat, 19 Dec 2026 07:29:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797665342;
	bh=yTHONnvtL2IAtz2UM3sNJxyP+1mFtqCyz1JDJPaBn5Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NIm65t5M471cMmJ9qUufhziLn1mgxJlXPXThTMxKIZPLfZsGC8GtgUj3lHCizy7q9
	 B8acdd+iG5h60iDcXUx1kTT8GM1kyTtrwZachy4iVusGW8AopOUZ/a/o3IysP8yD0j
	 CMSdt6fDD0Q1VhMxjppFEZiImnZ503Vf1oB99fyp47wNUCrhJq2UsRF0R8hEDX6G/a
	 4/Y6EogW9ymxfj8aq/b4QtUH9YLplM+ov2r8KCvCFuXSo0vhUdJs+7vIC89+oh8soa
	 1yaVlP+/mjK1j6IYHvt9jLNaU+2a3vRl9jcDtqlz+L+f6hah87/HPvYPBMsgkFMi2r
	 eVNl3g0hDTJIw==
Message-ID: <sashiko-outbox-279174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/9] PCI: Use cached devcap in more places
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hpaC1DaGllbihDQykgQ2hpZW4=?= <cchihchien@google.com>, linux-pci@vger.kernel.org
Cc: media-ci@linuxtv.org
In-Reply-To: <20261218072840.122022-2-cchihchien@google.com>
References: <20261218072840.122022-1-cchihchien@google.com>
 <20261218072840.122022-2-cchihchien@google.com>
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
Date: Sat, 19 Dec 2026 07:29:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI: missing Fixes: tag for quirk_intel_qat_vf_cap() devcap fix
--

commit 331cad4f6df46574f1de573bf0f369c47e319923
Author: Dongdong Liu <liudongdong3@huawei.com>

> PCI: Use cached devcap in more places
>
> Since commit 691392448065 ("PCI: Cache PCIe Device Capabilities register")
> has already added a new member called devcap in struct pci_dev for
> caching the PCIe Device Capabilities register to avoid reading
> PCI_EXP_DEVCAP multiple times, use devcap in more places.
>
> Also populate pdev->devcap in quirk_intel_qat_vf_cap() so callers using
> the cached devcap do not read 0 on Intel 8086:0443 QAT VFs where
> set_pcie_port_type() did not find the PCIe capability.
>
> Acked-by: Hans Verkuil <hverkuil-cisco@xs4all.nl>
> Signed-off-by: Dongdong Liu <liudongdong3@huawei.com>
> [cchihchien: dropped pcie_aspm_cap_init() hunk already upstream, populated
>  pdev->devcap in quirk_intel_qat_vf_cap(), dropped v11 Reviewed-by due to
>  the quirk hunk]
> Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>

[Severity: Low]
The quirk_intel_qat_vf_cap() change fixes a regression where pdev->devcap
remained 0 on Intel 8086:0443 QAT VFs, causing existing callers such as
pcie_reset_flr() to fail with -ENOTTY.  Should this fix be split from the
refactoring hunks for clean stable backporting and include:

  Fixes: 691392448065 ("PCI: Cache PCIe Device Capabilities register")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218072840.1220=
22-1-cchihchien@google.com?part=3D1
