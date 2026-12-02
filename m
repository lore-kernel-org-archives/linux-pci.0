Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229349;
	b=Y2KDV02uuA3rJF3GlTpKB6T/M2BDTHDXx7fSPCMiw7VDqK85356aFpzrQ++TfBTEp+dO
	 5+B0m5d9xm+k7aEiAczmYskyCQOvjZfn6P3e4zEHptoRucPu0dfSvTAeTQcZckLKk/6if
	 7NZOhmxr1VaYKPJrE525WL+LSuCuMfjQX6pTaRElC4T3nBp3ay7paLxsLCX7DkZQ2572+
	 lV4u2nx8duwhiRujMc2sHQiYmeCLHy9mdg0mUVqtBt4vGqafWVxXjiUUxhi3F96AHiQpk
	 +UtRnwEdOScePkhmFCKChrD2mEIuWnp5pRIxNahELzcVBZAmlwE9qgky7FHHgR/IpRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L4bkTcP+py0CVeLVYis8v3rlgolqfuTD9dq3uagN4TY=;
	b=CFfpzlZWj6jAu98vyuFrD4ODJ+eJ9Hgheh74Cud+QTxAeYIVk/EVPQlHwLKIUxjwMQHv
	 LhMGByRuWNN03LCxvXqwjIkfYWbySRZ9axKdAC6z5sXb70MgMP4COXk5jRS3ZWWTQBbMC
	 e+WznDq6BQJXl9iDM0YJVRo5J0vslxzd5XHvMKxDlEHSE2DM0yET1YMjHvDuFO4MlRnhb
	 EuHViEBq8VxC91i31lpm63Z2rXt27i+3MgrkjGYp6KcvZvt3xCG1+TUvyO3F4zhUg1m6O
	 Cnyb4bVGTmZO8lKwEUiMaUXhNErgEpHsjuxNnxyb+VP0NzqfwQtA57A2XZXUrgvIwfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wop2NZyB;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49B9606A32C
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 16:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D49B9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wop2NZyB
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386c337edfeso1656793eec.1
        for <linux-pci@vger.kernel.org>; Wed, 02 Dec 2026 08:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229348; x=1796834148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L4bkTcP+py0CVeLVYis8v3rlgolqfuTD9dq3uagN4TY=;
        b=Wop2NZyBdXVIrrKqjBmMs9tpniS00ZAWOPPOf7UF9n2pqUu2NbxKLwjpYcQjpW3VCj
         bLbwAl9Rh2rCCer5GhqCPMDWpn6j9/ddx4w7HkTeuldzQcEUiaGWFiVfTVnW08FZcQLi
         iRsCfu+XEWIksk40Id2HAOK//pQJR2HSsXBicZGdDY+4Gm61HqMWOhtlv+WD1SjMAPiA
         C4kkZ79mwI5HyqObQdV1UZPdh8GSrU9pwhHRubn3B+CPFHi09qqvHEKHuym7M0QgtKIl
         r3KTJTQX7pPd4mWujmhs0hkx0oI1WO1k4mpma+31NjLHLLeAjXOW/fQK+BKwW2nKuztC
         JSFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229348; x=1796834148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L4bkTcP+py0CVeLVYis8v3rlgolqfuTD9dq3uagN4TY=;
        b=vLnt4QP2s+tLk1+1bFY9QkIYAJAKhDmnATF5h8PRf7WkeoHVI8nCOL/VHwcYJhfMbl
         XKNGnBdykd6vVerk6igQBCD8kdK92nPHbiIS5sVuT7VC1pJgTKIw6M9CfPBNSDYhY35s
         cLYaqbnFOZE9uzkI2oInPtNIDytdPtmFRqJpHeB2oshLzAK97Ud3AGGuTqdqojj5q1tg
         SIGw/zVQYatVTXHKK9itAFZ7jR5RaPM9ZfnGcVpqxYm8lfbCTZXJc7376eOEbYfZZDzy
         U/Dsh4hg6a/W7VDZP9Z9VVdpf1GoO1aZyAl42VMFoV0KZpfREMKUF0siSNuvCyzpwz6r
         rwGw==
X-Forwarded-Encrypted: i=1; AL+hErGXdoN/9apKonS+vqJIBfGcUFaILHkQ0xGMXo8ihIE9I6cMWl6pnQn0c+MSoW5us6MttY4hSYcRGR8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kKyeOn8iIou3ZSjfAaUXa2KiDv9k0MbveKD/PnNavpZQsqNRn
	CjqSwdkhlcDegIAM/xyHRVAXUYCbTuCOesm+ZwjDjC43dIvlLvkakO1Z
X-Gm-Gg: AZFdTZfaiZ7+rNdCq92+I6DHqJIlB4Bf8Omd7bXdiUQEMa4gqxTarP+TNCWWuQdCN3q
	M1yliF2iS2h0W02Tzws9Lz/sJyMYZFCyDxb1niVIa+GnZMPolSKmmlNVd9y9ojouXJ6uykTf1a6
	xaoggOnqIJSAJZS7LQKpQ+ES5kvea72pDNXhwwczJ7gr405Mwm+yqUsycSLoYn3bWKfFeU/h8PJ
	/iBU14M0ixwNt6ekvn/tq/Hp2enEkBLfdIU7RLRLanmruJddv7TzIWQakV26ZSLRT8ZylnEzN5I
	o8gFTf8VIbyzdanmdWwvnyqmNYDhRPZmQWPePiE7BkFg7GFYiUaHA6Aq4Ki6ENr7nIxZPIbPpT/
	YaTJpRotgbdoxV6ortl5dwpmwAjFVAZJmywCNGdpEO65C/+/FUU9xI/6RmQaYZnPCgWGlrq4hPZ
	CqA0ZjG1ulwPwT1rTRZpxr/+12hLVmQI2MRug7LFaOJPpx+ER4ZhyJgsLcUw0LqrXvHggJ+Oomg
	/wpi77hytI/tI/bmJTogy1DTQYQD3HUc0p2s5NR2hX6J5iqOHbBrOBWCncbXgqeCCn90YTxh2Ze
	Njt9Qv+uYt9V9TcqXWWYimARofK2CY0hzfaccrTyagpfKWhruZu1BFgrDOW7dhlhuseRyK4taGb
	ZjYgNIcXXXaXTDrpd64vC8KsEAyOQtDH2AHtZZ5ugsfY7jwi4TKr9MmyHmb6MJohKOfPeele9IY
	c0Z2KPwgQmV0o1ZoQWnmF5jEVaOVsvPVqGEF9ZPfmBtXbj8A4+z+ZSmF4m3JM3mF2Mf/oqKjWFP
	A==
X-Received: by 2002:a05:7300:1c24:b0:384:a0cb:a6d0 with SMTP id 5a478bee46e88-3856de58f7fmr66022324eec.1.1796229347599;
        Wed, 02 Dec 2026 08:35:47 -0800 (PST)
Received: from cachyos-aura ([2409:40f3:1401:f75f:3f:38d6:378a:6978])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm43206725eec.12.2026.12.02.08.35.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:35:47 -0800 (PST)
From: Navon John Lukose <navonjohnlukose@gmail.com>
To: Noemi Calonego <noemicalonego@live.com>
Cc: Nika Krasnova <nika@nikableh.moe>,
	Bjorn Helgaas <helgaas@kernel.org>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] x86/PCI: Disable D3cold on Intel BE200 Wi-Fi on Lenovo IdeaPad Pro 5 14IAH10
Date: Wed,  2 Dec 2026 22:05:38 +0530
Message-ID: <20261202163538.56084-1-navonjohnlukose@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <DB9P251MB0572F7DD585DF4DF3D842F53C14C2@DB9P251MB0572.EURP251.PROD.OUTLOOK.COM>
References: <20260722021321.68902-1-nika@nikableh.moe> <20261025145044.22228-1-navonjohnlukose@gmail.com> <DB9P251MB0572E2870CA997B8016F0E8DC14D2@DB9P251MB0572.EURP251.PROD.OUTLOOK.COM> <20261202060745.1395600-1-navonjohnlukose@gmail.com>  <DB9P251MB0572902832C0C070892362D3C14C2@DB9P251MB0572.EURP251.PROD.OUTLOOK.COM> <20261202145602.33664-1-navonjohnlukose@gmail.com> <DB9P251MB0572F7DD585DF4DF3D842F53C14C2@DB9P251MB0572.EURP251.PROD.OUTLOOK.COM>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 2 Dec 2026 15:00:14 +0000, Noemi Calonego wrote:
> Would you be willing to review my SSDT diff to check whether the
> implementation is correct and whether you see any potential issues?

Sure, send it over and I'll take a look later.

Navon
