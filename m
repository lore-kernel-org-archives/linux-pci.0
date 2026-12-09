Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829670;
	b=F2L2jRln2I02zbIjWtj7iDLGP/V4UvWuD+nFhnEe3EGdg+llEjvfaycipT3Yc+5psjoK
	 4a7Y1IKYELm2V0ZgaybdPEezs8kwiziHGlP5H3zyIno0Inxoe7HfugdH3Z4a+155ln74L
	 wqLoT2Q3VdFpjGquKhGykkcZJdp9RjfBziFBQbrUvZiyjgUuJNn5xb7OnuX2C7q55Dn3g
	 TYyD8oxBaBIfcX07LslgLUFjK+pCXJ01Hp9gQnT7skDv1VVX2Nqsf/8IZCBCVbzuhHDkm
	 9ER9+NSXtr7mEPk+go5LYcgyNKM5Pw5SHL8l2lO4iGvCJLlqvLL/NFC9Y+lyAsXT4+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829670;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=D9ns97f/54C0Q5cBY+je0MRg/1ykD+szOA4MDbo1U+s=;
	b=OfrVWD6EZr2gwbLIvZ98d55C8e5o4JMZgofvGtDMD6Ba6FOkMY1zPBU/UVTQmAjCQ/5k
	 qxR/1ca01I5O6KYFCs0zheB5zZ6NwYjOULERRC3JydLmhiQAX9vyQK112/9slA7/J8U/a
	 s5CQv9FrhqeltEgNWoKRvXaqJR2+F+epRpLujoyrbxRsuX3QqD+da1O8ke4BDpgyZvJ3I
	 DEKF327RMCGeXgHaSemz3GFNoIBC/q/eejCaspa6bwS6SVG04F9FPCWsSc8FUIWXVJFvQ
	 /7R9W4jsH6vFYbcFZ+mUupCMBt2hT1SJl00t56NoYcpfr1zkc3j4YUHG4h4rAfKqwCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aIKPFXHD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDCBD606A686;
	Wed,  9 Dec 2026 15:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aIKPFXHD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 644C31F00936;
	Wed,  9 Dec 2026 15:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829669;
	bh=D9ns97f/54C0Q5cBY+je0MRg/1ykD+szOA4MDbo1U+s=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=aIKPFXHDkXJJtUS//cGaUKSMfm9aCfAtRLuuB+MWjvPrT6OdlyDGVZzmjo6xnzs1l
	 aregvNKVpCksaRB93iNV+Kdf5puz9LRmqw37lk3z1gfE/GVLH8ThyUEmeHkl6gP2CC
	 UyhFGWluygfcrwZatfGotvyEEV2H8LKBuXUX7RTHLhyibevt20JhS8TCmEKGmtrdqj
	 NaKXZ8dWlnK412imPUD4z5DRW23u5EBwgylgpu5gDDMKyz+4hztGLnWpvsiiu9zjvh
	 7PXiywcYC2gmSKolxyEjLBXUNWWrqh2i1Hp3OmjsZ8e4/DpNm+rQaP6YKRI4YMMCs3
	 Bd+g9RgNlffqA==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Hou Zhiqiang <Zhiqiang.Hou@nxp.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Vishal Satle <vishalsatleit24@gmail.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261118093731.43980-1-vishalsatleit24@gmail.com>
References: <20261118093731.43980-1-vishalsatleit24@gmail.com>
Subject: Re: [PATCH v2] PCI: mobiveil: Drop unnecessary msi-parent check in
 ls_g4_pcie_probe()
Message-Id: <179682966598.650958.6171457858259303540.b4-ty@b4>
Date: Wed, 09 Dec 2026 20:51:05 +0530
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


On Wed, 18 Nov 2026 15:07:31 +0530, Vishal Satle wrote:
> ls_g4_pcie_probe() calls of_parse_phandle(np, "msi-parent", 0) solely as
> a boolean existence check without releasing the returned device_node via
> of_node_put(), leaking a reference count on probe.
> 
> Instead of keeping the check with of_node_put(), drop the check
> altogether. The driver does not use the phandle directly (the irqchip
> layer handles it), other PCI controller drivers do not enforce this
> check, and without "msi-parent" INTx still works even though MSIs will
> not, so probing does not need to fail.
> 
> [...]

Applied, thanks!

[1/1] PCI: mobiveil: Drop unnecessary msi-parent check in ls_g4_pcie_probe()
      (no commit info)

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


