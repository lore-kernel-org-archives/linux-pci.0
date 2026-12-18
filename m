Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553298;
	b=Cn1304tEZE2AYP86VzuUYPnEhIcvSteAcDyErS+J25cpZMeP56Tx0BZEg09BKcOUSsuT
	 Cv7tfn54F0wusSK+MfkrPbI6lNigycf3dutCvv7tJHBqGiTQE6IPTF8m9/hLIZZlRxjLg
	 nOprLF7eYkHdsLbeYyA0YP63kI6uP1ZIVc3iIsIITWkWGfGpcnysU46SbQshXO8ObwnYs
	 ltdNBLSlkKNh3AUuSl3Rnql0NKE5lRAa9jcEiGz0NaSRYZP/u5+m+Uw4uL8HkNk8SQQ6r
	 U2P2pTElQ2PYCTwdsTPo1Ssj18GlDCsSzuHDQF6NBDIAUDnp4y7iMql9fkKybIkkTTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8PbdYpqzFT12jmfkHAZRqmxhjFatPuikHsCUngkati4=;
	b=2ao3RgnEQzGdHj8550uvmeEPM1urhN5e0DhZmTpMjbs9kT+TL5tGfXA3PxS8izidx8dp
	 wIRX4DgGJmeaH1gcBRwYKs1g2/Kr/e/kuSnq0w+dFz1rFnpXzvvr/hm7gJRXxukvThf+t
	 iwpMO96PBOa1BUcSMqiNeXupeCWtlSgrT55piNmWNGGa7dnQQ70Zzp/78t8geUygId26y
	 EVR0A00x6mjHh6zmKtBLgGzqX40wLE3s2VOGiCQmAyX+K/Y8PoCGTsdbiQBfFYpVDwxMf
	 udiKzUhr197ofE9mT561HHdG0Y2Xw2UOvLNmz+5/VT0XkZYs3SUTFtx/KNi0ks2BYAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="LmnHv8/v";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DC5606A32F
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 00:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89DC5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LmnHv8/v
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so24545ad.1
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 16:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797553297; x=1798158097; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8PbdYpqzFT12jmfkHAZRqmxhjFatPuikHsCUngkati4=;
        b=LmnHv8/vYJ74K86EGdNVJwJTf0jS07yFGnF5Q9NhbpeiEdbvoUoHz7gg5Hwd8FUOli
         z41UfxbYL3FxgLg+N/mJpXdfBaab0VSPgboV5vFCS9f76MtyNTZOwNB3ZTiV/ek/fKNH
         DZ+p2/MT6B+VTJTEWnUele1JiKjw1XhRN8uDv5fppyKxhKc/4DEou4sg4JtGWeMV8Jf9
         Kv8DLKSKunn7jISLTuI7Bfn0ms++WEngoyzcgI2lVoIr/gYSInlqmnab1NchOkYW6KHT
         wOq/JdtD2627nbcyVZCQiX8tWqGbZHw6rHyUzKjJODBVRDuAsG8jgHsnr7f11yAqNNbR
         hk5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797553297; x=1798158097;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8PbdYpqzFT12jmfkHAZRqmxhjFatPuikHsCUngkati4=;
        b=MkmaN3nL4gOIre6D+j5sBKp/flOSmOicj50ZzmlSAZvuZrDIgyG7suyRCqxn4cD8rS
         SnL9nO60wmS9ZuHrrXvHk9Db7QdWGcL5ftrR+wglNG8xf7SgnApAD2HcB9qFe7JTG0Oc
         3zXLsq9Y7zNBx7VGcUiXTjhwRVtSy7UjRBwn8VRasFI+TYDd4JpX09pcqlk+HLYgeiyg
         B6BSgMIlGPLzqMzS8mMBolW/MvYoOFcxqfOX0N/5gzy6kTGcrZdSams0caKHFZnC4mDW
         O3CH/dhZsFfj2/O0SynmxoUagbRjmedmckEc/BLn8Tmx+vxfCkw35Dj3lFX0ZQ8XR2Xx
         akOw==
X-Forwarded-Encrypted: i=1; AL+hErG0dvZFnHpVZvUQgbbndBuCvu3xVZqx6G8fpxOOihZlcVsvBM2jVcb6PWHlZzzdM9lttyosFyLZo68=@vger.kernel.org
X-Gm-Message-State: AB4q+uGE99mVFi3jg0ooZQHpqFAqFnYUwtS0sJCB1CpLuzBSisUoHsvb
	Ey5/HBQS+JNLRB8kuFaYVJh6cLm7WGjm4ov9Uh04aBgrn27oJy2VLYWF3COnRwY9Dw==
X-Gm-Gg: AZFdTZdoo1GhSnwQd6METYgLEFfQh3HTkceHSIh00lPQfPo/seQ3yGRxUDGnxM9tjfx
	DTOFw36/bOSbJ9yNL1+bCDJlSAe3Vk2XSbmtJB2Wkcu5rWfF0tl5NXt9PUuDwcComkfLSn2OqKb
	EepEyI7X1dheKsMTBwXgEAWmq+QkbGZpFjYoCpv6ph5PB9BhV1ZSL4dKF9E2PqQ3FMe2KQb4Odt
	jHQlULowfMQeYvhEvc9AP6pXw0HYIzy84Uv6ukTviXXA9Ldw9X+SvpW3m3/crWqqO2VAXHi2xDu
	4TOWKCYYb6SdTPhL8Qq5jMWtLWmr2RigPOjN9IRStcblQDR5F7aDpw3Ok+26NUc8jpd24Q5EcDD
	c3Oou/TXUyrH9gCCVRkqg+8YBn1MBlJ+1IY7N8g8hlus4aZS3ggGD9MAnu7wC5xJfJ0mUbyJw11
	InkqNpqpcGQcO/Vf2g+U3PikjylD1CqfV/jtB1pkdomFbguS/okcdggGbzf+J8U/cp3EJmGyVWk
	pzU144oZKzYniozMLTV/pt6fE7un58Ek88KmpioLBAf1335O5Ebj7WH4G2a86LLMYo+yPNNHJt3
	nPIdBm8R/5xgYJFAUrI0jiDLYHP7+0Ajxa0gpNc6YXXfR9LNoPqk9K4du2XtQ0ZHXrzE47nETMw
	luEEhjRSKWgJj
X-Received: by 2002:a17:903:38c5:b0:2f1:b890:506e with SMTP id d9443c01a7336-2f56cffab20mr249065ad.21.1797553296242;
        Thu, 17 Dec 2026 16:21:36 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com. [34.105.13.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893b2baasm853756a91.1.2026.12.17.16.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:21:35 -0800 (PST)
Date: Thu, 17 Dec 2026 16:21:30 -0800
From: Vipin Sharma <vipinsh@google.com>
To: David Matlack <dmatlack@google.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, linux-scsi@vger.kernel.org, 
	liveupdate@lists.linux.dev, Alexander Graf <graf@amazon.com>, 
	Alex Deucher <alexander.deucher@amd.com>, Alex Williamson <alex@shazbot.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Oliver O'Halloran <oohall@gmail.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pasha Tatashin <tatashin@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <skhan@linuxfoundation.org>, 
	Simona Vetter <simona@ffwll.ch>, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: Re: [PATCH v3 01/20] scsi: stex: Don't use
 pci_dev.saved_config_space as a scratch buffer
Message-ID: <20261218001952.GA3725165.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-2-dmatlack@google.com>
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
In-Reply-To: <20261215215406.985352-2-dmatlack@google.com>

On Tue, Dec 15, 2026 at 09:53:47PM +0000, David Matlack wrote:
> Save the configuration space header in a local buffer around the
> secondary bus reset in stex_hard_reset(), instead of in
> pci_dev.saved_config_space.
> 
> saved_config_space holds the header that the PCI core saved with
> pci_save_state() and restores with pci_restore_state().
> stex_hard_reset() only needs somewhere to keep the header while the bus
> is reset, but borrowing saved_config_space overwrites the PCI core's
> saved copy and ties the driver to a field that the PCI core is about to
> replace.
> 
> The device sees the same configuration accesses as before.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  drivers/scsi/stex.c | 11 +++++------
>  1 file changed, 5 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/scsi/stex.c b/drivers/scsi/stex.c
> index d4899816f7dc..7f14eeab6d18 100644
> --- a/drivers/scsi/stex.c
> +++ b/drivers/scsi/stex.c
> @@ -1306,14 +1306,14 @@ static int stex_abort(struct scsi_cmnd *cmd)
>  
>  static void stex_hard_reset(struct st_hba *hba)
>  {
> +	u32 config[PCI_STD_HEADER_SIZEOF / sizeof(u32)];
>  	struct pci_bus *bus;
>  	int i;
>  	u16 pci_cmd;
>  	u8 pci_bctl;
>  
> -	for (i = 0; i < 16; i++)
> -		pci_read_config_dword(hba->pdev, i * 4,
> -			&hba->pdev->saved_config_space[i]);
> +	for (i = 0; i < ARRAY_SIZE(config); i++)
> +		pci_read_config_dword(hba->pdev, i * 4, &config[i]);
>  
>  	/* Reset secondary bus. Our controller(MU/ATU) is the only device on
>  	   secondary bus. Consult Intel 80331/3 developer's manual for detail */
> @@ -1338,9 +1338,8 @@ static void stex_hard_reset(struct st_hba *hba)
>  	}
>  
>  	ssleep(5);
> -	for (i = 0; i < 16; i++)
> -		pci_write_config_dword(hba->pdev, i * 4,
> -			hba->pdev->saved_config_space[i]);
> +	for (i = 0; i < ARRAY_SIZE(config); i++)
> +		pci_write_config_dword(hba->pdev, i * 4, config[i]);
>  }
>  
>  static int stex_yos_reset(struct st_hba *hba)

Reviewed-by: Vipin Sharma <vipinsh@google.com>

