Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520181;
	b=H67lBuQ+wyEjzfILEQbpp2vVaCtKcq7fIPxaKwn4cVK2oXawnTanmNAu+xmL4O6Rwz6t
	 oPQFXcbRCDWv1UhFC5QZtcxeif9dPs2G9h7/ZSY5hGCyGGbo+5+avnG5G8apivXjgRGw3
	 2m4v4dARwy4cOxajVMF3YQlsKHrMiwf2Eoskzox/31qS2rR+4x5ssnry2AfoHKEUFNC/p
	 4nzpgCo3ceMWLiS4Kq6Ra37zxr2dVLtpADfJvsybFq0FODfu1ppn2hJPIIJLjMXxM1UkR
	 hnFE9AmHJy2hxXlI7NbdPvbMyNfZbVjTl303f8VbOVK55DWwbeNFHgU3AcUigaBxZOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520181;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ocQfJJeW/im+MMS12RE0kS0XOid5h3N9o1gEF9dTd78=;
	b=aBSywcWsw3n60P1n1IHdvGkMF2430zdgozQf+Fx/qGapk76dWlCF8hjwr1taga/E1GLs
	 I7moFmjzNKjPetli9PznrJYoD2HLIB6RMGN6NvzcfvvSR01Bi71JlfHa9udB6ng2t4qcL
	 kMWYkKcRBm9g0GzkhVuPdw/GXNwHavelqa6u0S120vM2Jwqsth/2c5FxDVR+B7R6d18XB
	 z6N9SjMyKgjzTc78FwvlLViYcHAuzni4t8Dne3H8vUYnvSvkYmnQvCiL6SNN0dYe2kMw3
	 F286s68PaM6i5KyaZ1nl6xxaEa9KKHqmKFLS6kNFEDmpSqgCthG1U1NlNZJwY95rrOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V1R/h66y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B077E606A31D;
	Thu, 17 Dec 2026 15:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V1R/h66y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 239181F000C3;
	Thu, 17 Dec 2026 15:09:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520181;
	bh=ocQfJJeW/im+MMS12RE0kS0XOid5h3N9o1gEF9dTd78=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=V1R/h66yNktKtQKGeOZhI+fvimqYwYfcHw5NfM8kL4hM3mOVhvtYPUHp1OPYpGgbn
	 7mY2ZjDCvvX7YC/l807mNhr71qTQ1WW7PycC7xLnUH796+oJNjVKqNdgssQ6oIu/qM
	 lqzKQh7NhVQJtWrq46tSeMErGMoC4YbSjBbDEbxWb0LcuJX/5AqjJdEQn+0eOcUSx3
	 yy+QjVio3bhJSD6ZTkw+HzLau7Efl2PBVItSzmSFbYtVF9FySl4vUS74riQx3DbYnT
	 ssFjeRTm7C71kuggBSF9wujmqRcJyDf18rstNNlKtJji52M8lMnx656YaGAcVyoDKv
	 XVhJtydD/0uNw==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Aksh Garg <a-garg7@ti.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 Chen Wang <unicorn_wang@outlook.com>, Han Gao <gaohan@iscas.ac.cn>
Cc: Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
 Han Gao <rabenda.cn@gmail.com>, linux-pci@vger.kernel.org, 
 sophgo@lists.linux.dev, stable@vger.kernel.org, 
 Jingkun Zheng <zhengjingkun@iscas.ac.cn>
In-Reply-To: <20261214-b4-sg2042-pcie-cto-v1-0-2135fb251015@iscas.ac.cn>
References: <20261214-b4-sg2042-pcie-cto-v1-0-2135fb251015@iscas.ac.cn>
Subject: Re: [PATCH 0/2] PCI: sg2042: Disable the Completion Timeout on
 Sophgo SG2042 Root Ports
Message-Id: <179752017671.121028.17391167131353694696.b4-ty@b4>
Date: Thu, 17 Dec 2026 20:39:36 +0530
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


On Mon, 14 Dec 2026 04:06:18 +0800, Han Gao wrote:
> On Milk-V Pioneer v1.3 with an AMD Radeon RX 6400, the SG2042 Root Port
> records Completion Timeout and Unexpected Completion errors during every
> amdgpu PSP memory training, and some boots hang. Patch 2 has the details.
> 
> Patch 1 adds a Cadence host flag to disable the Completion Timeout on
> the Root Port. Patch 2 sets it for SG2042.
> 
> [...]

Applied, thanks!

[1/2] PCI: cadence: Add flag to disable the Completion Timeout on Root Ports
      commit: b3560fd5b1c910f1551cba40b62a3b21b597abfb
[2/2] PCI: sg2042: Disable the Completion Timeout on Sophgo SG2042 Root Ports
      commit: 7d04a177981725f0d49023c939a0cf3806596a43

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


