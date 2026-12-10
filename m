Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919544;
	b=BPhNm9pwxl7DlYfDFRo1myWV3p+/CzKw1TL+4cxKP8PzwYlHwl8FtlWIC5aDyPQDjOzu
	 OUltfotVJjmMTy/0dFnrrxBdU/juo5NM0cyrEAEJ3k9wCNnMkC0Voru0MwKjTkoXqbLmI
	 1mGZne2pLZfk3g7jX+fbsLPe+YdkTd44H9LfCKjF1Hk/eSpM1A3tHwkeYXQIL/kMyXx6v
	 Z0KMJlC2HAo2VyX1MuOI1Zkx2VMMf7GVCh/0U6lwlAmYAhsyv5MYS5pTJuGKNnwPEFrx2
	 I2ocuAQe0uun939lkdx2E31NswOJO72NqLb+9ZDvZ56THYXdoOe7SEEIW7OHXV86bBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919544;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=e8ha3oGXA7i/Eh479HCeaCW+XexpfbHrELmAK+317Pc=;
	b=d5lKYrFfLHIDDAdGDsv/Ncz08XjSIHeqaG8t2e9CYNPFxN0RBHKnf4RrXjyrp/tb4Ocp
	 ev4VpLznxE9/IcsIC859CZQdI8oIFON+rW6ProkBtKYtop98sZV/NNNeOe2baLrxuzpnz
	 kU1E3CgmBPc90CC6yYCX8Avnz5t7+GJzYCKWDNhPDqgPxfyWwPcf7rR+IDBymdo7r8vD2
	 y6vtK0BJbH861wYd0QqvVw6tSu9KmkDhCp+Ib6AkC31F7JC+uEzr7L1epW34eewLJ7p0j
	 37VR46YARTbJiimZApHvJoQeLv+2TXm21Oxag/NDkLV0qKyQ1q6s1HuEFZgBvI+GTnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVNFlGFd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E349C606A31D;
	Thu, 10 Dec 2026 16:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVNFlGFd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 681561F00A06;
	Thu, 10 Dec 2026 16:19:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919543;
	bh=e8ha3oGXA7i/Eh479HCeaCW+XexpfbHrELmAK+317Pc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=NVNFlGFdduLWPXUjWoAYCfxX+t4sRoNcGj62kmXQDGCqo1OvZc8jH62NE0QT6u+1R
	 TzV9hNCy29Kajl46Gi2b0Pj/f+jhuQAvSXDgNt+ZxDU4A+t8L/7drdy7eiCkPE0fWl
	 nToyuWdkBA8e479+jdEo5JBsliaQ9e801TUr7h7Fza5o8wsjhHgJrEuNwGlrbO+XRz
	 6JkMEnUuw7a64xnys/MrhQXoVL5FNlU3fQbNIa5xcMgRKpMdgY6TPOMadBa5Q4j/LI
	 PFM+A/o7MMWz2NeU3E8a1cutYi1ArClNmK2wfhtZHlxd6RUUcDUFSvXUee8h3uPABx
	 Kbc4RvNAIEvWg==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261210082249.828845-1-shengchao.guo@oss.qualcomm.com>
References: <20261210082249.828845-1-shengchao.guo@oss.qualcomm.com>
Subject: Re: [PATCH v2] PCI: qcom: Mask PARF_INT_ALL_3 events on Nord
Message-Id: <179691953996.831357.8791301367387014272.b4-ty@b4>
Date: Thu, 10 Dec 2026 21:48:59 +0530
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


On Thu, 10 Dec 2026 16:22:49 +0800, Shawn Guo wrote:
> On Nord, the PARF_INT_ALL_3 interrupt group is unmasked out of reset
> (PARF_INT_ALL_3_MASK reads 0x43fff), and its events are routed to the
> same 'global' IRQ as PARF_INT_ALL. The driver neither handles nor clears
> any of them, and the global IRQ handler only looks at
> PARF_INT_ALL_STATUS.
> 
> Some endpoints send a Device Readiness Status (DRS) message after link
> up, e.g. the SK hynix HFS001TFM9X186N NVMe drive (1c5c:1069). This
> latches DRS_MSG_RECEIVED (bit 12) in PARF_INT_ALL_3_STATUS and keeps
> the level triggered global IRQ asserted. The threaded handler then runs
> in a tight loop with PARF_INT_ALL_STATUS reading 0, starving other work
> and stalling the boot (RCU/SRCU stall warnings).
> 
> [...]

Applied, thanks!

[1/1] PCI: qcom: Mask PARF_INT_ALL_3 events on Nord
      commit: 737a341c8cf97c8e7502b4aaf715227f895a4f0a

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


