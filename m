Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969438;
	b=WE9H22RTj4XYjjMK1rTljiTOybKfYQDzFJ8zH2nM0kFcAfIONHBub2LCBIkqaitiRH6g
	 /pLQJUccvjMtuc7UeQh/74uUnzf5+IQuDB68Jm5DMXG/jTo7I1SwB4FovtihlWdj76mOi
	 SrhHW7SIbM4Y5PYHDAAm3kMufe8EAKmT9bGGQzCczXg4FmdSNZZBUxcm3Wp5Aan1yMKPU
	 030rI570i65qv78qNElUlUrqwl6yN77PMx38SsfiLHXoPLnCzkzauOeRI0vVdpifK1UP4
	 wwF/WS5u/qtgJFLz2P27oU7osd9cW1PbezwRS1TBn3DULgVHIb8Scz2/Q/eNlYdWMSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969438;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=qJIqIvQRrQxL7E7byDax0xYY2FvsCY/LnqF5VcHtj4k=;
	b=rDrKYvXCFW2RVcwLR3YJ1lTSq3PCoOVmiP1Ok65VF4ZSPHHwaWGoP+DAzqJR8gd8r1LU
	 E70ljC2rns04MnEf1SBVXIA+dfNOciFLjxj7CEGvxnv4wLk+1mRKdIfNe+bzItIi/+VKR
	 rxo+2pXPUrGV6sHoapl0qM48/zhhrqmSRHCOVHknbxvMI2H/ZYpNLxu7RjzLxd72L2TMr
	 fGi2QW20ZdD+JibQFOBGClnGwULGzfTNprh6vrYZXuAtmEei22AebDkfMaiO0/aym9DSH
	 CsRpaSLs8SCSd7siuXrj2QNXMIdZhMAtvblft3SFTDIavmT5KyYvdKF3T48at0IA4Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YakBLy9V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647CA606A31C;
	Sun, 29 Nov 2026 16:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YakBLy9V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FEE71F00899;
	Sun, 29 Nov 2026 16:23:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795969437;
	bh=qJIqIvQRrQxL7E7byDax0xYY2FvsCY/LnqF5VcHtj4k=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=YakBLy9Vp2TK3IKPt9e2Xr5wA2yktvZp/iZY4wIldANX/39/eeVKNpmIxS7tFOzm3
	 vm4KNKrMqYS7B9eN8BVu3JQn5wbyPnWAYUVKNRSMZs15m9DPiL0IfHDLWjt5VqhcIn
	 Ei8yRbG8tyu4cF9MNOpNeW5z/VVk/rwL3F4c9LPWZBYS/TN7/3yVrwiv5xSZsyQ+AT
	 duF67ujw8rXTRnqDfTSb1sM7X/m+MIW5ri0LORLxX6kcQKd5K8vWPN2u1TEwTouCcp
	 6gQUXwTo/DmTpe3DfGf+Kkw42ae3B1r58F8b4FDHSHjz2HzbMBXgotTifISBKpnpvK
	 qvmEAkdlqYdlQ==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jingoo Han <jingoohan1@gmail.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: konrad.dybcio@oss.qualcomm.com, linux-pci@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261126-shutdown-v10-0-fed60d9687f2@oss.qualcomm.com>
References: <20261126-shutdown-v10-0-fed60d9687f2@oss.qualcomm.com>
Subject: Re: [PATCH v10 0/4] PCI: qcom: Implement shutdown() to avoid
 SMMU/NoC errors on reboot
Message-Id: <179596943383.39032.5713630139878332462.b4-ty@b4>
Date: Sun, 29 Nov 2026 21:53:53 +0530
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0


On Thu, 26 Nov 2026 10:46:58 +0530, Krishna Chaitanya Chundru wrote:
> During system shutdown/reboot, power/clocks to the PCIe controller get
> removed regardless of link state. If the link is still up when that
> happens, it can trigger SMMU or NoC errors.
> 
> This series adds a shutdown() callback to the Qualcomm PCIe host driver
> that forces the link into L2/D3cold before shutdown proceeds, reusing
> the existing suspend_noirq() path.
> 
> [...]

Applied, thanks!

[1/4] PCI: host-common: Fix early bus-walk exit in d3cold_possible()
      commit: 02faed5ec326d747a07456cafb6bae57aafb3aee
[2/4] PCI: dwc: Force L2 link entry on shutdown/reboot without D3cold check
      commit: 68b0b7f5b9280e313308a7ed140425c3d44883f8
[3/4] PCI: dwc: Add dw_pcie_mask_msi() to mask chained MSI without freeing domain
      commit: 294623423f6f84a044a0186b27736394fb80fcef
[4/4] PCI: qcom: Implement shutdown() callback
      commit: 29f7bbe256e4c6329d9c0263e892f5c31a57fba2

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


