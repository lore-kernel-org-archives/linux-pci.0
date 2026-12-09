Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827393;
	b=B4ZDB1NbHUGSmErLVvzka93GgjXJ4mplCtvU4jzL1L/X7YZAquZbKaKF1rTG5R8w4Xf+
	 DquocXkGs/pN+G8LkDuYRatbbRaPvKq6DZqhyhMYcZSLj3pePiRq4zq8AuaHvU++1EcWj
	 XC4oyQy1CV4ibdPGTqPGva/tgL9AxYmtMKiwhYJo/TsG+yZxJCBv5DGfDQWDq3lrlejzJ
	 bwyIXXGZA5Y+Eav/koBOe8aGTwfADW8U0gJxALRJ5TNEzJZXuTDcdvHRnUB4LAQjiJPMr
	 C0nigF031YYZAVNg1MeT/sK8mSOvi4YG90u8rk1PghilUNsFlECAVIVcnZzuVZrzEgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827393;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=r5FRulEf8bnlhUS1xajg7Wkge0BWHTV5oVZCMCSKMEY=;
	b=VjWxTFd+zCsZoUdlohZ/HSGG56ce698U7X8j1QsgWN58wXz6RoIObDB04foEh6JFakdQ
	 Krs7JUzQkjDogQgaTw8QgqVv7/8ZgO9tU6CcDJn7IaYMVXQkF72qFV/ulpyVPaLOj587y
	 IFSaeiKzfi3cl03v48k+6KVBxYlR8PTBKN0hKMi10oi6rtFjLklG/H+4NSKf1gA0duSqy
	 zooyiE7o3WVkv1DOxS0+UGYwUpdJG6APKbHDNawLJ0EOoX9ZOrmV92BWcOvupJg8a904J
	 jX69ZvpHPDt6/El62yaw3zVpjSA/J6sJCwOkEcK+Q8paxYZT9MxB9SdRtqksEKwEQmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C86C606A31D;
	Wed,  9 Dec 2026 14:43:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3E7C1F0092B;
	Wed,  9 Dec 2026 14:43:07 +0000 (UTC)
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] PCI: meson: Fix potential use-after-free after PHY
 provider removal
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: Yue Wang <yue.wang@Amlogic.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261118-324f82bd41-pci-meson-0@mail.sdu.edu.cn>
References: <20261118-324f82bd41-pci-meson-0@mail.sdu.edu.cn>
Date: Wed, 09 Dec 2026 20:13:04 +0530
Message-Id: <179682738418.82809.5399257347063075684.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1329;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=2JQa3VqKEaNfenfuLAIADc9pR+2v/i5LrL/+34SygV4=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGWj63QhlyqwdkI8c0duP++60Q6qaeL8PiQMX2
 WAnamDrYriJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxlo+gAKCRBVnxHm/pHO
 9ZQ0CACoXFDWsQshi7r1cAG7f8z4lLTiMzf0D2iWh5xre38YfOOp+g+MRLDtzFQFERPqJWjbZeV
 H/wp2q8Ix58Iyd28skiA27ZMKEplaHr1V1O7pm3pDj+t99uXePKDcbHMPdrrBPvKkFde+gqdVld
 YOfBFC0/CIAM540POIij+8oBh9zXWnNDbzKvOGpYcSHpxYIi0oW3uC3+Zeptzd8Qxh0bg7iZHeP
 qWzAZg8qoIDBHPxpIhMURf3SVdejBEyFrUAMOm53TD0Wiv0P8y1PFEGmDMbvEVk02X7C3vaO8OD
 taRtKJIT8vZeQjt/OBOf6IlLCFsiT0Z+L+pqHjdL2kqP2P13
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-11-18 22:28 +0800, Guangshuo Li wrote:
> The PHY reference keeps the PHY device alive, but not the provider
> driver resources used by its callbacks. Without a managed dependency,
> unbinding the provider first can leave meson_pcie_power_off() accessing
> freed provider data during PCIe removal.
> 
> Add a managed link to the PHY provider so the PCIe controller is unbound
> before the provider releases its resources.
> 
> This issue was found by our static analysis tool under development.
> Fixes: 4b0dc84b2939 ("PCI: meson: Add missing remove callback")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/pci/controller/dwc/pci-meson.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
> index 8559d132dcde..251673bc5963 100644
> --- a/drivers/pci/controller/dwc/pci-meson.c
> +++ b/drivers/pci/controller/dwc/pci-meson.c
> @@ -401,6 +401,10 @@ static int meson_pcie_probe(struct platform_device *pdev)
>  		return PTR_ERR(mp->phy);
>  	}
>  
> +	if (!device_link_add(dev, mp->phy->dev.parent,
> +			     DL_FLAG_AUTOREMOVE_CONSUMER))
> +		return dev_err_probe(dev, -EINVAL, "failed to link PHY provider\n");
> +

NACK. This should be handled by fwdevlink.

- Mani


