Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889195;
	b=3EEyRbx1MLKOR5+/UlqNWw4Cwjb/z9KtCPJnMDnZho4yoEQJkWepF+Sdp9ZN0Ir8J0Ee
	 CmRWG3S9BUSvk9OVtgs/NUaqWAVhXYUsrytjo+HUmDznpgI1h9R5Q8cqw15GjANUZnc6o
	 qPDtOrmr2jaZYihSjyoF8UOEec7sG8WUA3Jo2Hvd/f3i4MouMGDyNc2MifLoC2OcSO9q+
	 u6uR1i98lIujxRdRz79gq9sOnUpvHYruPk7A5XRutaIIQNexUW88iesjC6UPkYelDwBHJ
	 BSoQJKQy5vob1RatC3RMKGztRb8AVa/yXjVTHIhBgg09Bd4lUUw0YvfCmNmifj8hRVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889195;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=1+6ZrcFvcRcDI3Kqwfp6o91bUAVBBZacOuaQnW5uQWE=;
	b=qCJHYJLCvT0GPPj9TJaysoJcWBR7iv5eXaUnyGodZ/Y2nGkGro8jK5bODCp4rKX0SmN0
	 C/VBULg1BJJmM1OJA9/Vt+A1Agi+6Ex+Sx7HcXKKmV8OM5pKH2Sowgawg5W8nUkya4edu
	 drPn96dQHigUBbQDXKCW617Q4I+4gVxdiKvzQdJvyyHAbJyZfOZFCW/luOTpE8k15ALqf
	 txRCzK4cCHFmwuEU/H+bONHnV3+cHHQ041ciZfsKjYas3gnpTrbaBHxq0+APg+EyIa0Xq
	 znjZfLeO/PkVCL+77p4gM4nPEXAFlTm40fpeD5WjRd6UI/YOGCbSlHc4kgxtMPaf75g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmUUuj+P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13DB1606A31A;
	Thu, 10 Dec 2026 07:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmUUuj+P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C7A71F0092B;
	Thu, 10 Dec 2026 07:53:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889194;
	bh=1+6ZrcFvcRcDI3Kqwfp6o91bUAVBBZacOuaQnW5uQWE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=PmUUuj+PWYHvoQPBDQVSXaqSo9QzGqFwMpj8jMoatdMGyGTP54zU9+nkFdEaSMs34
	 A8WBhrF3wpH5mD41Fu7kD3a+6Y3zTQPIm1R5WCQrktvEDgNOS25SHGWawW7NzDMsDn
	 F02OTQbpADrkaSGpq0QF3Uncc8iEp/VFjNJVQS9/9CJXjqTdD4Pi0kU5bjjcWOYWtQ
	 mu4l/VSTRWQS+KBfdZF3j8DKMh2s36FUNxsJSpJOk092gqGe8GwIquk38WMofNLCJk
	 RN/eJfuLpbAjXcktp5TQmVgwLlFc4JR4h83xReQYMkk3WCO7IbpLnKBbb3mLApmtDj
	 ZFTRTGLlch7QA==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jingoo Han <jingoohan1@gmail.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: Rob Herring <robh@kernel.org>, Igor Velkov <iav@iav.lv>, 
 stable@vger.kernel.org
In-Reply-To: <20261209130743.619645-1-manivannan.sadhasivam@oss.qualcomm.com>
References: <20261209130743.619645-1-manivannan.sadhasivam@oss.qualcomm.com>
Subject: Re: [PATCH] PCI: dwc: Skip suspend if the 'pci->suspended' flag is
 set
Message-Id: <179688919120.744424.7224645441456161322.b4-ty@b4>
Date: Thu, 10 Dec 2026 13:23:11 +0530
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


On Wed, 09 Dec 2026 18:37:43 +0530, Manivannan Sadhasivam wrote:
> 'pci->suspended' flag can still be set when the dw_pcie_suspend_noirq() API
> gets called. This can happen when dw_pcie_resume_noirq() fails to resume
> the controller and the host gets suspended again. PM framework will trigger
> the driver's suspend_noirq() callback even when there is a failure with
> resume_noirq(). So when dw_pcie_suspend_noirq() gets invoked when the
> controller resources are not active, then a DBI access can lead to SError.
> 
> [...]

Applied, thanks!

[1/1] PCI: dwc: Skip suspend if the 'pci->suspended' flag is set
      commit: 03cd0b63ec9e8b4e9bfe8178a9c8a467b3431c89

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


