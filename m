Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969491;
	b=V+qxsaZooDo0rWI7BR0s9CksZVpSt1jyMqaf8rr2kB4i9jAh05lFlFjz9BtqOJ3n7CAn
	 5Lu13/bL3vJDQqwU62BL0/z0CTXNtyZFGdum0PUNvgI8FFSb39SO+/6keWHKgYnQKByVi
	 pPuyqNRrpxSDpvZZq3lUGM7LnNbJ/z8iLoGSeuadPo1uexy3hwk6bLhQrYSYezyABroc+
	 +p4J3bnbz/hrwj3+1z6tUr8B/2JoRjaIVplDmEhX+LN6xn4jZVBYOVe9j+Xay1HGW1dis
	 68jrQrGN2nMbt73G3rCpySwy/w+RA+Ajko+gAQPFi9kC83V29ictyW5s32Y+WLbibVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969491;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=767voyh97VtWDDh0JF8xg6sQwhlaEcFj/daL/ncwTN4=;
	b=oUTrsOpKyCm+TGM+O1zINvuY/ssKwWRE4xzovDh4stkTFMOCqwyLwim6VxN+37EUMIzm
	 aIggu9v0euWHCyUC2okge43JzKbgI7ugbVdDcpdqUDXRsiMx5jRTBVlHVbJ1rOTvj2Tf+
	 drGRe9jSBXjMdy69yNy7OpfmgQ8Nx5avG3REQ8h6fr0ik0o8+BwfE7y4XZZhC7h6HRkg+
	 3vePTD4ZvX9xvMDlrQhEeEkvMj6Eloi5ex74yaMtky5YKDuZfhKAOllJvLRyHSgSJJ+07
	 5RlypGjA9wAdqqKt/pFWNdcrQRLZ8fs88Kfzm1FIYrUiFNTQkbodNep/3oEhG3EvQ4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOoflkPy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B8F606A323;
	Sun, 29 Nov 2026 16:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOoflkPy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 830D71F00899;
	Sun, 29 Nov 2026 16:24:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795969491;
	bh=767voyh97VtWDDh0JF8xg6sQwhlaEcFj/daL/ncwTN4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=gOoflkPymYynGJ/X6RTrlv91Zy+du0k/snwAnfyiM6MHxG8mgaTK6EApj/kzTCSL2
	 LMsSwDHZTG14o7fFUnIRNdRQ4si2II6TpI81KaAbdtmxSP5JYAdEjEZwYLjJXL5l7z
	 bFntdfEcZ9qPp4C5/5bCaZGe1sze/rSvmrumIeRwgQ0SFunebJaFBWFuAsKkTqTS9l
	 QBYzrRUXpgC0aD9vIWQj5a9pJVtk5WfzyNxyquLz/eisszjO75j0CTE7VM+livUhEC
	 H56wXyZLm2+u3Y+LY04RIXN48/xYt/Bq1BQR9y1mn+WP9AP5e/vJUQ8eky3cYufWP6
	 q98oV1+IoTNsA==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261126-qcom-aspm-resume-v1-1-a34625656e92@oss.qualcomm.com>
References: <20261126-qcom-aspm-resume-v1-1-a34625656e92@oss.qualcomm.com>
Subject: Re: [PATCH] PCI: qcom: Skip ASPM enablement walk on resume
Message-Id: <179596948815.39301.10933197655423550886.b4-ty@b4>
Date: Sun, 29 Nov 2026 21:54:48 +0530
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


On Thu, 26 Nov 2026 11:14:34 +0530, Krishna Chaitanya Chundru wrote:
> qcom_pcie_host_post_init_2_7_0() walks the bus and calls
> pci_set_power_state(D0) and pci_enable_link_state() on every downstream
> device. It runs from pp->ops->post_init(), which dw_pcie_resume_noirq()
> invokes on the resume path in addition to the initial host init.
> 
> On resume, the PCI core has not yet restored the downstream devices
> saved config space, so the config accesses performed by the walk fail.
> With a PCIe switch in the topology this is easily hit, producing errors
> such as:
> 
> [...]

Applied, thanks!

[1/1] PCI: qcom: Skip ASPM enablement walk on resume
      commit: 22ae3745fd04d0c3bba7fc419d754e863f0590c0

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


