Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482072;
	b=z7pvKhXDwtb/9bxjNDPS2e5JlLSStu29wb3N7csRe+ss6BPgD2DpFLnyeWjEWE9oegh3
	 ZAXK07McE7TG2vs6WfpBdL8CAu11yji7SEtDyCpPhYKBEEWJVgVRHGUZKwWzzGWELFp+9
	 ZFGcNqp8BtxS7YEG4NE1A+Edhyq0/TLrtHctNHR+FGp9rZBuqvdB94yYzxIyI+cBKc6ot
	 ijeYzYdFal3/JfmjJ7trLUADSt5+KtOPea58bicvRpqwpLsUH/l6e+GEHdXm/NA+Rz58O
	 Gtn/DH+yVHlKORcxAT1aX5ZEmitTWke+SZ/loCmYoAdlKheabbPZ8k/hNK1JqGINzhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5hwFM7e4jTyVh73jcr44WBVE4FBjJhPP2rdX6unRAAY=;
	b=wmIghtPIUB7p2SXrkmfUcDnfoY0RfEnZxYYfXkDImofXPwDHbbc2dZFNvf2rOKfjacna
	 Qpctnq8rvx/rq7CorUp6sdyR5yptShnF0YBkRGk0lvoAprvbgCY5WzZGiRxJE4IZKSRtK
	 AJjS2CSV/3yPogp6wkBYKXrDIigXz7u06KXO7e5f6Z7yYw7D+YvGnjCNsp2I4hXOwz73L
	 obyQ919Ex9QWlD5Ny18o71OtLMrQR32fsXXTaSPscH//bbipAe8evueOyVpq8ypJbtHU0
	 q5ANlrz2/S02o1U8sa1oNXsy+LxVZ/JtADRjll0bPsEzYD29WiW06bTgoNHr0Zok7CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YrDl1QTe;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA18606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 04:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA18606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YrDl1QTe
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8f0c6476ba5so224288b3a.2
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 20:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797482071; x=1798086871; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5hwFM7e4jTyVh73jcr44WBVE4FBjJhPP2rdX6unRAAY=;
        b=YrDl1QTeMmIn9PiBdFhskQg0EnCRb+5gFx0ul6OQk75xyj9E9hSiXqdBnb+3aadmiH
         lXb270rRooHLucLcrYtqlIk+3wKGxNPFBOl103cHldDELGlRk811B7gesMaEz2UjQpa8
         Zg4zoiRrANyMK1B5kPAfL/fP5Mx5encLKB4GkpA6WINj/gYTDECpZt/2da7KN3GHmFbM
         44kAFz02i3qjgdFYAl2/eNfI8RUDghGEe+14ST/pAajEhDgWE65EFdr3KovY6Yoas5Sk
         S7rpoWGAdFSoyHmTQ3TMzqn2akcuTGmyC3drYPiCPdU9PTGmc75UjCLUygeiPd0UoJsL
         55GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482071; x=1798086871;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5hwFM7e4jTyVh73jcr44WBVE4FBjJhPP2rdX6unRAAY=;
        b=Cb0ZmNR8ZavQZCJuYx2Hmhv2F7ctnM3rOPLVnJus8TriAJIw/Zpc64jgBhGdFfAuN2
         NAh2DGeDPkIBuEa4ND5vyv6wSdR9d6uI4yIsS7My8qn/k2Afu51ALNnqXef7MWCgwutM
         STip1WSBJ+XhE/olVZHScR1tFy23yIrueGPUGfImcePYCV5IG8L5DjQhbahuy88bGtEO
         Yjo+SjB7cNWjdJOcj+Bl5W0MZ6hi/WXYt6WRG14oyv8oBIgPQbGUMa1HUI8KyvqeWCjC
         wmcPqnRqrrjtDMtOHyoSnI3AOapN/2Xk7cC9PMtu1j66Gy1KJHjIsOpDkOEsTI4rhvtp
         nDDA==
X-Forwarded-Encrypted: i=1; AL+hErEJJSV5qbH7VfuGH04k4BSOxfR8i6oo3Vz8BeJio4zFKVy/cHf2uMTdUdkDtUsHLHUwaAx+2uehtdY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqAb43sfzCOpjXq5x/cLv1OlF6ZcO14wAuLrSPms688c/nm3GV
	43A/rQPf2OJZ6/LZAW4zvaJjDdfanLLTXnASrRJ9WqiKmaVeFB0KQ93XRW13GSw/ovGkPWbb1g6
	geuUGqnA=
X-Gm-Gg: AZFdTZd0N/wOh7USSpOjJPuHOGZGcR9TiwRut6ZGBvaDki8Lqg7XaKadDORndz7Qbx2
	bqVGB52c2DaUrKtQZYC1emC2veSxxnxahWfH5vogaU59fdhc8PKp5k6pFnOR5mg3IGEG/rrpqmH
	FXdVgEmWhFMaBaZxz8+8e0pbjcpTKTvuQAUUtQwmUKAo7bFEfCzM6p8kFU5urwXUZ3S6WTIYHIJ
	3osnGSJr00e7Em09QpVU7Vyu2G+yvVflz51kCxnzwPfbx87w85IP7Jm9zCPS/UrYs+k0sp614jF
	97axTKl3K3Z9LicOtNkm+QcCUQ7yD7rcszs5vJVSPw4fRA8+7Qt1ip5XVPW8xKSjxyLehHGPJ/x
	+hxAl9GH2jMYqCuqYG50lubvwyFS3nE4G6MPIPRmXEDRXWhU9gx91CjuDvnHN0xcwTeLFSU8sL+
	+TF39KpibAIsqfq306IlL4gBOSIkG+r2iJ4YH99qvl4BJzwxKvQzZG0IWsUWg13e58/3eSKGCwi
	L6+9tY/i4eodrs1MnXFTB5NBJ1aOVXqD97DM1yAVg764177LdBFfhEcQizi0jQ6tS0sm//QIaq/
	rLlzJ5w5k3lK/thzhrdSVrQHYba4cXxtHwqCKTUEDrAHyVqI81I=
X-Received: by 2002:a05:6a00:4307:b0:8f0:55a6:3916 with SMTP id d2e1a72fcca58-8f211325513mr417002b3a.22.1797482070772;
        Wed, 16 Dec 2026 20:34:30 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f8ac8sm7021486b3a.23.2026.12.16.20.34.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:34:29 -0800 (PST)
Date: Thu, 17 Dec 2026 10:04:27 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Minwoo Choi <binast.c@proton.me>
Cc: Pratyush Anand <pratyush.anand@gmail.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	Arnd Bergmann <arnd@arndb.de>, Mohit Kumar <mohit.kumar@st.com>,
	Jingoo Han <jg1.han@samsung.com>
Subject: Re: [PATCH] PCI: spear13xx: exit PHY when host probe fails
Message-ID: <ayNmUyBTcJkeA6bN@vireshk-B250M-D3H>
References: <VO-xiWlh9yRLEVe3Mi-X4bP3aC-oMuz8tYuwJg_zeJ2jo5GazUKVm9CHv23fQ3KhvcUG2EO0REx1dvxhc60F4Arez9KA5uRxRw9G4rxftkQ=@proton.me>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <VO-xiWlh9yRLEVe3Mi-X4bP3aC-oMuz8tYuwJg_zeJ2jo5GazUKVm9CHv23fQ3KhvcUG2EO0REx1dvxhc60F4Arez9KA5uRxRw9G4rxftkQ=@proton.me>

On 16-12-26, 13:48, Minwoo Choi wrote:
> spear13xx_pcie_probe() initializes its PHY before obtaining the clock
> and setting up the host. Errors in those later steps return without a
> matching phy_exit(), so deferred probe attempts accumulate PHY init
> references. The return value of phy_init() is also ignored.
> 
> Check the initialization result and route subsequent failures through
> a PHY cleanup label, after disabling the clock where necessary. A
> KUnit reproducer makes the clock lookup fail and observes PHY
> init_count remain at 1 before this change and return to 0 afterward.
> 
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
> 
> Fixes: 51b66a6ce125 ("PCI: spear: Add PCIe driver for ST Microelectronics SPEAr13xx")
> 
> Signed-off-by: Minwoo Choi <binast.c@proton.me>
> ---
>  drivers/pci/controller/dwc/pcie-spear13xx.c | 12 ++++++++----
>  1 file changed, 8 insertions(+), 4 deletions(-)

Were you able to test this ?

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
