Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613659;
	b=BAUkXIYquGig2XWKf32yXL5TVotQ6BNsJtwW3+1w90Rmj4eYhmADIDXUswaHQhcRupZA
	 FfFbgvHBxsaR7M4D7YFNLix08lEyTUrRAiJIXTNDlBSCRis2mM0HUYJ1dOL+JBN4I3zi/
	 ISUjimPZUB30ZuPd4qPdu4DR1Ec5BUF5G9K5efcvanrsoQHnHR9PrGr6iDnsPbYjSLIgE
	 XaCj4hhk36q0wIy3kFS1j3wdf6osADvOKC+9pbdolwFFi9PDFlF8odw09evawbZnAHGbf
	 I+9AM+GjmrCNjKLUCUunBFruCWPn+2R2sHv8okuJU2IJ/CTXP9pNxKuSwoH3sck1BBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=e0eFSlztLokx9i6RoUlXZ4fxpxyL1Du8kiVtIJueF+c=;
	b=y81sJGptetgktQxfL+sJnG7wzG2qOjdoly7G4yLBQLpQFbE5jRPcMRcHxyyx9yf1UE7D
	 rg/QeCO5DvQPl/Dx9sHm8kofpVjuIkQQi4zn61yVdvRDihToWECpvRywePqciJxp6aWOs
	 vlvxSu72TSQP14WiZU4hULl5R3SZ87RhildhY66dNfNA5JWMcQZGrJbLZtY/7H3EOlNvG
	 XkWbDnNeojab7Cm6WQOyGslNyPJfTrbtTgfoWmCQaABk8mqOeek1i1PAlRpY/+hBXgQZR
	 3zXU3Zd8y9IVcMng6J5AZaGgbr5j+Jvf+3Lnq2Awaux4RBcj7g9WLnMEfip2EJl5G5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RYkNLLj7;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF11606A332
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 17:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EF11606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RYkNLLj7
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c56c8410f28so146549766b.0
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 09:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797613657; x=1798218457; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e0eFSlztLokx9i6RoUlXZ4fxpxyL1Du8kiVtIJueF+c=;
        b=RYkNLLj7/ewL6yu0wI0LYrUDjUBNVr6C/KHIWb7vfUa3yqlQeae20gMKiGF/aCRyQ/
         U+yuW4LS5kmtcMnbDtMhCLq454edSlDmXQcFtK7kxxGjPWHa35lt1ojDZNJrXhkxLxmN
         ew6J8JSp4VBCzpFWL5Q28f6XFv9/4msJjReBKThyfU3Ulktbl7HVsoXiFnAfC0N8PJcz
         0kUHAHP/ZASePHTw3x8rJWzeK0bgqMgNIJCjrz04BQyIKKNvbu6nxb3Z9qEuSDDGnV3Y
         VMWhOddFEMR/XJpyNGYcPKC+VBhQ02UHLtteCc+hGKIeIcMTigW0AFMishirt0j5uCyY
         57lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613657; x=1798218457;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e0eFSlztLokx9i6RoUlXZ4fxpxyL1Du8kiVtIJueF+c=;
        b=qUh4C03WYpUdrNn4NcPTOV4v3yoYnrhNzxyWiusd2fZaMFT05Q8L5d/z0I2AY8Cvn9
         E8kqtfAYOCOGrJNuuD8N2ZAMAEyOpTFoSfNbQC9F1ujyPyJ8PlvLfUkGZWujJ0wez015
         Lumx5oT8P8Vu6zyxdI3bsXsz2Eth9c1yIJ6q/KyoBsZjnwET7KhkR8qPDyq0cJ71s9eS
         IX1Zr3Xvta7ycIGtLPAZixIgGtW/WB+IzrvJMXenf2jYKLLVbroATcriBYb5IsbVo64y
         HzqlYu2kjoRYgPd6FF+nIsP+IwHmR3druBAsBMK4eLv1Z593tMRk3MyDaHHolRSG3eo7
         DJgg==
X-Forwarded-Encrypted: i=1; AL+hErGNfqZXKPbxIsPZkPiouzXIfT4AxCo19BfAosr9SiYDHYGOt2TCG78MW41/BmnRTXoFOWn8lmmWA5U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvSAlSmgfqFpEYrSFeDS06ew2mAMA2LzRqWgeljdnGtGpmGVdG
	ukjKn0kQjHNLyUL36QRaqi1u4VXzTcE9gA5ugq3UJk6JxRptvm2wbGUIMjjvR1SAkbc=
X-Gm-Gg: AZFdTZcPVrwed9RnfBN3uO1DEPIdaVGkudLDnVCp+JnL7V/kYAoreF9CsKn1MrmAAWa
	LWQSrxb4Ingv4MS0ZNcgNuxBoVcZ+o1C/JKQEnQQ56xjPVmSRIyXkBXODfCxVpz574zqbN7vG4h
	Y3G1M1FnVBYezq4+L0MxJl4rl3ZxioChBEiPStDeTIP/VQ36LtulkIrtIvGiNEXx8xE+AmIw17A
	rAHL4O3L37ZOkk7meQniznFHq9XUOOjaDMeP9W7sgvqlHAfMp8iAPzpQeCib4BLqL+zjVmOc5GO
	O5HX7zWuE7VPyELCU+C0mQwPpGqIXm/EXWdC+CxHuL4QzaOvWw/E8u76z+k/zuqlOKvAxtV9IWH
	oFfY/PFagMXTWAimy9xcgkVcrc9JGPAq6eBJw+yow0g58TmknmLvnR+3uSrYS1GpSz1UfAukK/Z
	QWD58gsB5a5GXNZf8grf2H4Bm71ws+Gg6rLLyL/8eLXeQOT+E5oML0H0bLCPHz9uEQlfnmjj3u1
	eFM07S+F9dyTFlCw4ckqClN92uaNcxszl25YTi93zsf5Ldcf5gsHDL1AADEX0Nnay+QcKwMIqfy
	+H9Lpfvq6CTPcY1qrvFp4MC/B6hscbs5qWdkSYS5bzL0Zl2KwOJ6+LvwaUwxP8HS5u/Daj8TLKi
	jjlN2Ujoljcu1qQWwcD+C62ksdMbGwupRk40GIA==
X-Received: by 2002:a17:907:b411:b0:c57:4fd0:69d4 with SMTP id a640c23a62f3a-c5991481757mr37633366b.18.1797613656661;
        Fri, 18 Dec 2026 09:07:36 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm22683388f8f.4.2026.12.18.09.07.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:07:35 -0800 (PST)
Date: Fri, 18 Dec 2026 18:07:33 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Han Gao <gaohan@iscas.ac.cn>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
	Chao Wei <chao.wei@sophgo.com>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Richard Cochran <richardcochran@gmail.com>, Chen Wang <unicorn_wang@outlook.com>, devicetree@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, Icenowy Zheng <uwu@icenowy.me>, 
	Yao Zi <me@ziyao.cc>, Han Gao <rabenda.cn@gmail.com>, netdev@vger.kernel.org
Subject: Re: [PATCH 03/12] clocksource/drivers/sg2042: Add the SG2042 shared
 timer driver
Message-ID: <ayVnvmKMc9WG-sTw@monoceros>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
 <20261216-sg2042-pisces-v1-3-f0466c2bda53@iscas.ac.cn>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="cfu7qlys4bwye75e"
Content-Disposition: inline
In-Reply-To: <20261216-sg2042-pisces-v1-3-f0466c2bda53@iscas.ac.cn>


--cfu7qlys4bwye75e
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 03/12] clocksource/drivers/sg2042: Add the SG2042 shared
 timer driver
MIME-Version: 1.0

Hello,

On Wed, Dec 16, 2026 at 08:45:36PM +0800, Han Gao wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/platform_device.h>

<linux/platform_device.h> provides of_device_id.
<linux/mod_devicetable.h> provides many more *_device_id that you don't
need in this driver and thus introduces unneeded and unwanted build
dependencies. Please drop <linux/mod_devicetable.h>.

> [...]
> +static struct platform_driver sg2042_timer_driver = {
> +	.probe = sg2042_timer_probe,
> +	.driver = {
> +		.name = "sg2042-timer",
> +		.of_match_table = sg2042_timer_of_match,
> +		.suppress_bind_attrs = true,

Is it usual for timer drivers to have .suppress_bind_attrs = true? If
not, a comment why this is needed would be awesome.

> +	},
> +};
> +builtin_platform_driver(sg2042_timer_driver);

Best regards
Uwe

--cfu7qlys4bwye75e
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmslaFEACgkQj4D7WH0S
/k7XGgf/dNfLN8YnRSmzFlm3nooyNkIa8qrieG4SmX+jpjl0Ho/Wkmc/eo9sF9BL
rM2bsdmUgU33fT0B976RLXq5nolDf3TNuUKQ5mnuzrN/KrUWe2rR6bG7K8yATFzq
nYfwmUCqpgnbrIrTFwbby8EaeNH2EcgWF4z1OZ4aYLCGkfds5UayVCLSdqvVV+Vs
81l8+Ub6iqVpcAiNQYzrWp/2HBdVaxIEcyxPEv1Q7Jl9oWFAE+OCL05rTWn7j+fF
dFY7QIvXGMJAjJCh9qO+fPftE3rs99xlTJkdLyfvlmdtuBtjX6r8aFPjLk/xsi4n
aZgXueXN0oN6r5X7qx7ijiPk5/iEtg==
=bQit
-----END PGP SIGNATURE-----

--cfu7qlys4bwye75e--
