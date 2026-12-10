Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869306;
	b=EH4UYUesD2y0W2DDOGPdI1j3f5rbQNoNiqOvWMm4hNUHEfB+BJ3PdduFv9TqotCm+cJr
	 ibmxz93M6v1BWvFEZK9aIoFySOr0si95Z8VVs4XmpnqlvxperJe7LK8qtSNk/4dVNs1VB
	 SIoKyzbOdTX2HIlSt58eZZjmhV7P3eXfou5FvzzliKjVKnHKKl8y1gUlHxO3jD87AA+t/
	 G60/HCGMIlbgvjKEQqgHHOD9IUVlUPj3JvDqA2rZw0QGK22RJ1Dxf9XXlbby3Mkv0oN+q
	 lH/NumthVD+qh4eiYCJLggqoWIvt3nhFn921fexpOzrgF1/EAGK8Riv6AslpscFcXsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869306;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NbeechiWEizDwzHeBrjCIY3TJR4x+7aRZYvKHsA4ZvQ=;
	b=LfXUXBWsl+wpJ9MIffaxbkXnc10Af9OwTzU/2EMehfwtP5SHzLkX7TowELFa72kr+HXE
	 QsMtj6zzijYa79AZEb3ruTWC3Mcf/bYcXpuaJ88R2UHTTzArLC4Z4/A0pc358yQxGCgYm
	 MNd6BocFML25ObQckRiH2bRW8Z1VpliPUyRUzbeWPX9FEERjLv6jlmXudYHEcU1x2rTWn
	 klagYBDUhdFMLK5SFKMqJkE+kulqAMgar0J9kHYHRvgo213vxVzHkKQ7JUQ0F1f3vzEB5
	 G3AzCoGQ4AlWVCMLjp5tmGqJz1xuAfuuLQ022NEBiE2LcXg78HevCK9PM4DCrPVY0QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MydTaNZH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0041606A31A
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 02:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MydTaNZH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EC321F00936;
	Thu, 10 Dec 2026 02:21:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869306;
	bh=NbeechiWEizDwzHeBrjCIY3TJR4x+7aRZYvKHsA4ZvQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MydTaNZHd43OcHW6fzYqYZPXe439Meijm6nE0QxP709KvUtBqHDcPHzxpjJXDWVsC
	 LTT3Lr74esRGr78/PFS/faw/m9eZB2gPBIHbQKxTM57MtyMKXkloA+11MOgnoF2R8U
	 K1JTya6QQ2kooQMwM+1G4kq48p/+6hEUJYUFgo5KC56VLJp9mVFdll8suwtb09oCFT
	 n5bzaagGTe6Mj4tQ/sRbjM5Vhxl42APF9XNWY7XniR9YHcQ7zWGr0/ODV0g+sFmqDy
	 lUznLCUVvJ3LI2H8DlEP6LMRD278/T1Gvo5yCxNYjOrjTHa3ha96cc1L3/IGNjihjy
	 RTqvCh4wIXkqQ==
Message-ID: <sashiko-outbox-259987@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] PCI: meson: Remove dangerous MPS configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hans Zhang" <18255117159@163.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261210021300.1804221-2-18255117159@163.com>
References: <20261210021300.1804221-1-18255117159@163.com>
 <20261210021300.1804221-2-18255117159@163.com>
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
Date: Thu, 10 Dec 2026 02:21:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: meson: MPS drops to 128B by default; commit message
  contradicts PCI core
--

commit 6c42a73e99382944de2c35cc8b598b7dbea39070
Author: Hans Zhang <18255117159@163.com>

PCI: meson: Remove dangerous MPS configuration

This commit removes meson_set_max_payload() and its related macros from
the Amlogic Meson PCIe host controller driver, stopping
meson_pcie_host_init() from programming the Root Port Max_Payload_Size
to 256 bytes.

> The PCI core now increases the Root Port MPS as long as it remains
> less than or equal to the MPSS of all downstream devices, so the
> dangerous meson optimization is no longer necessary.

[Severity: Medium]
Does the PCI core actually increase the Root Port MPS under the default
pcie_bus_config (PCIE_BUS_DEFAULT)?

In drivers/pci/pci.c, pcie_bus_config still defaults to PCIE_BUS_DEFAULT.
In that mode, pci_configure_mps() skips the Root Port itself and only
lowers a Root Port MPS when a child has a smaller MPSS, while
pcie_bus_configure_set() returns early without changing MPS.

Without a prerequisite PCI core change or a boot parameter such as
pci=3Dpcie_bus_safe or pci=3Dpcie_bus_perf, removing meson_set_max_payload()
from meson_pcie_host_init() leaves the Root Port at its 128-byte reset
default.

On default boots with downstream devices supporting MPSS >=3D 256, this
drops MPS from 256 to 128 bytes and doubles TLP overhead on the 1-lane
link.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210021300.1804=
221-1-18255117159@163.com?part=3D1
