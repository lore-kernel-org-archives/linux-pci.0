Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720131;
	b=qQsUfQS31Ks8ROxr9gODRmoXc5ONcjmXVMidoSBIiyoLI3hdmmpEJbsTifyCyPZyw3iD
	 v0ZshwuHEWK8HOFZBhNn+ruydseiW6X+OqK/8g5XuadMpo8N3msIsFljE1vusohZruFaU
	 wGoV4G04PuKDjbm6LmgTk/+LPRMOqH5UAJGn1igS8Y+d8qGa+WnQUUk9qZNxhbryHwbdX
	 cM3CuVajN1i6lHB/9uEX+Ff/8Ud2wyRz9/b8aQzdm8yiQLQxhlRrSWrwhlubWTCO2bugy
	 9jaPCSt/VPAyYuBofuLLBNux++cKdR0jlQkiTw2ogp3c5X4zPh4JR6axEcKOkkvBCLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
	b=Nmy4DQ7WKHquYdbUw8xWxY5P1O0EJkc5oBRxXm/PIOy1kIBp1BM4+I8WPZh9bytqJDbG
	 8Z0ZJUsuDzUIrxne+jI3xA4Y2+vjQ4NPfO6hEYrY7MHMUEP8tlIqOOdAOKNqxHmd7REyi
	 pBFgpC7Ltqm2X0x77u9WKBIys1UkHBTMb2tpAOxxjD0qJUHHqg15ODdQWcmsgRP5U+H1c
	 uyZ/KEcUhErj2jGLiU5CiV5OHzCB9fqsdmcgrUWSULoM0vLLYsC/9H4jumIzlcqAehXEm
	 Xf2IDdNSB7OknilLUUL2otPVok7fXEZnLdHkGZuQGL30gUmqQESBBe3hF1SeJ/HDROQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+AwdVHR;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E492606A33E
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 08:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E492606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+AwdVHR
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38190551625so5781549eec.1
        for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 00:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720129; x=1797324929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=q+AwdVHRius8tDAeVKTyjmaYYOGs1/SlmITZMuKKrxG76yuKt+WUEEZpfDyHKFoTlQ
         h8Yz+NfHAX9xHa1lqB9kqZFSh8kulZBHDBNsqfLWRjbuBYc35zwMQbbmW1fnpQXnKg9d
         6darqmRZKdPt/1zg3x6tp2V4bHSGgrghs1ERuMwKpdeMPgfzIb/GtesW4Pri8cPCo9Jm
         +55RpzqkA04J4VAdTm2Q98DC/2sECk4W6jXgVWIDPZnrpQZSPK4oLCwTJhLFRALpPkOf
         9a4BDRXVs3HLydE4lWlS61WXLhjs6VxyzHbAciUJENpycG2hPEypVJd5TtYRYNwoLy32
         BC3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720129; x=1797324929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=W61I0JPVx+3kGN0eVG70NiqibEdatBmC4HaN/N6BvB/Gk/uB4j5zru9pXOp1CMPIYU
         SsXI/copK6+wOLJH5OdaXUEVCMy8ehavPt+GvqePO3pfqkxnnQg2N2Xz4h3Mi+MTgJp2
         Y71u4gG/rQdBFEHfUc4xFaTak2pwKKSt43zKCIXGiAtRH4cNyiz1Aq+SejLaUuWJphNn
         rVuMrfcW6PEwn8WajbG97cgyVzT0hWF7aDWcdYfOeSrf1l2GoxQCPETVQDsX46VZ4nql
         RO4S9NYYNgCvNhhqdA3i6karw8E6/vjUyY3xG5aOAGzyZ1YSW0HhGh2LlM4jsH0o8MAR
         p98w==
X-Forwarded-Encrypted: i=1; AL+hErFzfGs07HL+4mAv3fPQRDIRiqEleR/OzMUGFZLo9AQQTgZuL/Nxjnn/i4842531HiYtBpSHPrzJKXo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8uRksM2rLnEItyJHfud5P8Gf7ULUMt3Vzk2V4BOY9tHivFJ1U
	VIkxXBHfcg0J+21RVn1O2zdSB7V6LlL7jJ+T4oAbYKWBhlCy4UKy8es=
X-Gm-Gg: AZFdTZcLFc3Gg7O2rv3IukXfxttPu/7h1B+zZ2ILtp2zYeXrPW7HZZIN3ikV/ZQPA/W
	xUrn+6oYGfbW1yvMXcIYT/WOYxK2MN5xJtw1uOtxo4LBVf0msDS+VDqJGI4EsdMK5a7c90f7DJh
	LPKCtjxmMJisttRrQyB+LPlbpVWC2N/tlDozdHXQRejmbJ7en3dLLrmmOAN/DxOKxxbXEI4BacT
	J0HTWG57wjHZSl6RihkMeigKUvQJh8V/qS/9n1t2Dw6g07vrWhsZwaeVi5ZlXZOCkk/WL+sKrgM
	9dqfufnFgUZZ26grZi4WAn0WcXFHQUwbjKFRqONQS+o9X1TOLL/zdVj1hyn4W9Fd+wI4mCXOiJ1
	ZjkJjnm9mcG6pzXTgvYimxnVasw0CyVyFqt1v+HKgBIZiWIc6u+IWemx4zJjVBImxtqurVd3wfT
	8jFUwvGOmwPx8NDbMWUE5Y3i9CeHc9q8K6NFCHPOh29clb06F2g66Z4XNWr7nHQyLEmPRVbaJKz
	y9GlxhLLu6wIvt1AyawDuzhWMaolfIad37rEWttvVqt1xTW32lqAKrXSA7+/ImAaa5vOzy3RVAa
	kYZ78/y7N7VcuUwAV8IsJbrqfyHPbXOvqqEYeXhME6fgUZxzjhTN/fH9WH2T1M2Cmw==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr18970076eec.2.1796720129270;
        Tue, 08 Dec 2026 00:55:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm56475527eec.19.2026.12.08.00.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:55:28 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 04/14] iio/light: add new driver for macsmc
Date: Tue,  8 Dec 2026 03:55:06 -0500
Message-ID: <20261208085507.5348-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206225510.5bda292a@jic23-hlaptop>
References: <20261206225510.5bda292a@jic23-hlaptop>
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

> This turns up quite a bit with devm_ actions added to unregister it again.
> Can we perhaps consider a standard devm_blocking_notifier_chain_register().
> I would be a little more complex as it would need to allocate storage for
> the two pointers needed to unregister but not too hard and there
> are a lot of devres examples that do this to copy.
> 
> If that's for some reason not acceptable outside this driver you could
> still have a local version.

I agree that this should be a devm_ action but IMO it should be a separate patch
outside of this patchset, as it does not really make sense for a generic change to
be in a driver addition.
