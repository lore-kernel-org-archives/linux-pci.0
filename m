Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089933;
	b=KBIjNXULUgBV5Grush2WuGTZ5raE0Syhk6XlLZ/EmcuYNJ8/MK50pAHfmCdZ+bG6JLWz
	 u1AQLOv8lkkpq5HZbB6UwDf9C7AGWiMttLh4AuXbvQFXXfCOFRuqmc8PCfE0+b/UnzFom
	 3cuLZNCKAUl1bJphwu+8dbAxbd9+fC/zULf4JX5j/6Mf6eB3nBOU5LZxTAc083CGsLaWp
	 +AQ2cboEHlaQUBDlAp2F0VzizP6Ze0r/N1rTcppGlx3HqT84I2o+uXy1RoW8yFdK3eWbL
	 7TQ2FYXaSguN0DNBS73qE8f2oacb/dPSJ0TmQVuaF87HeCOX8NvHy2xY11q/vfI6hFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=THE7+oufxc3Ki1u9Svt5/B9dk/4E+Pva/QvqVrY3NPg=;
	b=oTVMpX+X7fPr8w8j5e2u8HsA0+Arh8EL3mqG3TQJ7hAn8rnf90RTOfc0/LeMCk/b57j6
	 XbCL1YblIR8DOehP5HNe0xoKPviajLjEo1xP1Yr9X1/ffz8GbXSdKibvgT8PGmNpd2oHL
	 zkOWokjze4SDf7ysRzGukCCF5u1JzEu+xCRG7UBF55H8GCX0FecojvnaaXO6O9Q9t2m2e
	 2LKp1ORbN8l39Ze7dPMcX9jNB1qI2HXkOTVqOw2WzGqkXwQgZwUgeWM/2/HIuKHmDtP/g
	 TRJac0VpvV3hKQ+zlqLJZC/8K9/yVfGWtmfIwl6DcIwdGKJ1Bjtg/3Eyx7sfHfPx2iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xzyrib8d;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328A3606A31D
	for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 15:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 328A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xzyrib8d
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso15894065e9.1
        for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 07:38:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089931; x=1797694731; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=THE7+oufxc3Ki1u9Svt5/B9dk/4E+Pva/QvqVrY3NPg=;
        b=Xzyrib8d7XwV8DADwR9yAE9T1CdZWDA0KMUj8RNhzdZBUIoycU8mCv+fa5FbK9LI4Z
         lqeSbdUjvfDiUprEBUN8moeddsxBKUOayaXrfewRMjuclhKhF3JPDZkWEJE3iRGcKMtu
         9q/Abj+qorxrdg10TZOA23Ka8ld+owMWWa0Sg1CPq82bny91KmOmFPzOgiSywZjyXI7p
         OUyb/0pQD+BAUwb7E1+6tsPowToOLlSpizNLGZtgUuQWlS86LII624ElbmfAWKzuvZJw
         x6GAtDMEQf6m/1DOaDk0a5/zuwqrQrtETba65n9tglUIqkk4yUasnf9GQReX4YKoFFn4
         Peig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089931; x=1797694731;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=THE7+oufxc3Ki1u9Svt5/B9dk/4E+Pva/QvqVrY3NPg=;
        b=qrOgliqnffs1/ZvgnoIOEoOvYmdHpswEleZovJlMUTYeksd0T90YnpKuVaoCJYC9/F
         tDcmqwNBIkV4IZUTwkKuZMDKq131ysUZVeEU1l2nsnlmBZ7yOlukAwygQh9yO715IZxs
         fguyn0wb1gMsjO8oPkkr2R8kxG2BhZyqEVeB2/PLevvpX0CaKMtoCReC5N1cd9o50faW
         j1pxgdnDf8cxwd40Kbfj72LQKxf7VHcGYmx3cUHJNtFQeOg6sGgl9qK3rFDikN9u3MRt
         mczcyoB045O0vQe1sNnygXhV7giB5FHyxl0gB4i3pa4Uhi/ec+1KtYYegQBQFHRyH8z3
         6LLw==
X-Forwarded-Encrypted: i=1; AL+hErHg1TwCUkSAkejfJb1o02JeSdLcrxWAN141eu/NNwr8ZKo/1mUe3ye0W5TPXcerW3KEurEFEYbKuZw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+b3w/+T1SJpdvsCnTP1Wsj7fQAOWCk8ZSlURgrujx6YUAagHTs
	30KlbQDl0GKcPJwXooUuJY0fM4TE9nUuJVb7fncP5vhfNq/ghwrp3GQ=
X-Gm-Gg: AZFdTZdCOOKSmlvbz/wM2Vm4TmzKf5RgXnz8HoRQ/KEgah/5a3Nc9zlwZsMv+bYC8AA
	ZELqPJzj6JNA5Jbk9S3EqLeBdNqWlFdGLpTflwohkVTwUtusyXwILBaVE/3nQc3Luy2+Ht1RXyA
	E8v7fYcceB0+p53zCf/UfSDnd+pCE+sCTSEzM+Lm2kdxVQwZHhnb4C2LjgFpezHtGXuTtah0xu3
	07juWQYcnZ9L/Je+YtnUMScVoa6Kh7WjZ21idYFFp2TLPwOgIbjtTZ93K6u2qvXr7AIqOE04i7O
	/xmsSlUWbdupYVHk9/vf659+4YwoZv74ZBNjvugyI1GWwFmNsyHBgIR/tHkqxQxvMIT6A8ja5k9
	ybjoRD1SAggbEKl5qhCznjJ0db25/5DHwK2XPmjihmOtkI7Whd1xOj6/qUkRfj0cjIW3fPv+NzE
	tApfAhIZw5+5yvJRSCBg52wttnh8pkr4Cvgbz/Q1MCTmFgeWQppWisvW6aquOzW3ytwBHy40jxH
	zD7uzOGVI/ooZXVhzCTL1R1/Hhx+xeLQK3ZdKHXF3+MftOjj8wKcT2xa9ezEMWkAH23c8tFpT3Y
	aGsUslOJcNrKrnuMTXoj7lrLi6Gy+Sm7e+IeIMR+K9fooMs7tDqsBzZ4BCMz4wMKvhz/J0jV/cu
	UUWmY
X-Received: by 2002:a05:600c:3b0e:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bc34d44daemr37075265e9.6.1797089931515;
        Sat, 12 Dec 2026 07:38:51 -0800 (PST)
Received: from localhost.localdomain ([31.223.2.198])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d7fdsm97478405e9.10.2026.12.12.07.38.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:38:51 -0800 (PST)
From: "=?UTF-8?q?Habil=20Eren=20T=C3=BCrker?=" <habilerenturker@gmail.com>
X-Google-Original-From: =?UTF-8?q?Habil=20Eren=20T=C3=BCrker?= <habilerenturker@hotmail.com>
To: habilerenturker@hotmail.com,
	bhelgaas@google.com
Cc: andriy.shevchenko@intel.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	mingo@redhat.com,
	tglx@kernel.org,
	x86@kernel.org
Subject: Re: [PATCH v5 0/4] PCI: Add pci_power_t helper functions
Date: Sat, 12 Dec 2026 18:38:42 +0300
Message-ID: <20261212153849.9897-1-habilerenturker@hotmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128120858.8737-3-habilerenturker@hotmail.com>
References: <20261128120858.8737-3-habilerenturker@hotmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, Nov 28, 2026 at 12:10:10PM +0000, Habil Eren Türker wrote:
> This series introduces helper functions for accessing PCI power
> states in the Power Management Control/Status register and
> converts existing PMCSR accesses to use these helpers.
>
> The helpers provide typed access to the PCI power state field,
> including extraction, setting, and comparison operations.
> The series also updates the Apple Airport reset quirk to use
> the new comparison helper.

Hi Bjorn,

A gentle ping on this v5 series. Let me know if any further changes
or adjustments are needed.

Regards,
H. Eren Türker

