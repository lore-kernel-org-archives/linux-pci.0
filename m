Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796342693;
	b=QlSdTESArYYdNWivjSMhWaVwgBXBl2iBS3cyZIa2QPJ4ldh3AkBuf7Y/im1l478PNxq5
	 xgbJZqCpoPTeYiifpvYBWeUqCpyohej/E4CuXGI7POADs3ttZM5y+w9HeFK9UFr34dN4Q
	 tHoqt/Z0a3ceaelptZx8tQnDUdZ4d18erDSkpuEF/YGWCHmfx4XXRLP5PKmGKBHatQIEh
	 CnHNJqTg9QY6w14qUy2I3nugH+K/owUavbaJZhBwWs/Bdn03SMYoW8SEnn0UjVFZb03iT
	 cdqjhWWmFO4CXwaYzxwunqUkuOxKX2gK9X2Ud1HRvWOsUPkKjhmGbnHg8AXDL19hHOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=esgWOJjayzQLIORXu5M7hiYj6AR4O7dE2zhjOhRHhqI=;
	b=tqIflrMPKX3AKotd1OoUeY1PeD78y0n8PD8PEC+ejfcbhP4597BG7O50yHnLOumluhoY
	 3nAjPJ30vk2CHi+7nORZHWIRk8QUggJmZ8r4aYy9zzuxROVQxJM1P57tE95RdE4QcuRYz
	 Bu8UZ0kp7PPXsI+VervTCB2qHR2YrEjKuOJBTjG7r22Im4n/lKtHxiANbye3Z4ir7NHiG
	 22Sq+mfjN3AlhZ2WyEAcL4JSQG6Us7vlHf9mazq3ln1zRLenpspQ0gE6FYwCDL4F+bTRs
	 ZyJjVQO5WHlKI1/rxkEvmCBnT94VoJ6JOjVgrbUDjyrT+aP1S1IZ0wtVIIxsD7Mao0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wnnOyuC/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FDE606A32C
	for <linux-pci@vger.kernel.org>; Fri,  4 Dec 2026 00:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44FDE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wnnOyuC/
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-677d35fd1d2so391883d50.1
        for <linux-pci@vger.kernel.org>; Thu, 03 Dec 2026 16:04:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796342691; cv=none;
        d=google.com; s=arc-20260327;
        b=XRN4+VLRPDAbgT2Ez1n7FFD9sxx5MkT4xVEA64n4eWI9jKHJofLYt+yM/SPs3Jlo1I
         5eLmuUs6OV6M82ZewiNY/TdLA0Eq2Mk6vkKlhDOrj1NuzRfX4GDUtbtibu7fvJ8lHrg2
         t3K8dEWWpLwXkkyjDJIIg5VY3F0Iwn0TlLGoHOd8JXz65OPcfXlrc2mgVrw6gIpHHSap
         bp3Ym8EfPLxm1vqUvUfJwlNiknSH5sa5+jGTSWwABN+FAHT/H1MhKgJX87tG69NeTU0C
         nqvRAH9lFoPsAJClUQR297Rqc4t4k6eXLF5QSia0BDqoX5xhCT5CF+R1LO3wYhMFEB1z
         A1Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=esgWOJjayzQLIORXu5M7hiYj6AR4O7dE2zhjOhRHhqI=;
        fh=Ffm1mpgnkQ30In6j5uC7rMxQz4x47J5g31AWvF5Ept0=;
        b=Q57T3KgJT52vWDodd2fehP8OCUhExII+Wy6Roi/FIG/8SVXMKe/BXgrufaTtJbHksQ
         suX38cNGmH/VRjO7CWxqiWfhauAgYwEFwWU04CIllKz51x1y0FqLDrctr/sFWjhLbNmR
         /sYrBze0QCItjnUUQxmx+NW0oi2cj6b6jUg8u7/HLhrRrFaRrxa9zzKG7TFxWeEYhl6L
         xNXOw4akXWGUJbJUXB2LohAaG2vkuA9jU0s1aoh/rd5xLPMTlG3Vc7/EHDhrAtBRIQ4k
         JCwbSx/g7cE2s6Pf/b8unn4pkzZvcoMz+8uZ5tG6Y0PUUhU8kw3/FpHPbUJeT0nD5178
         Ik4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342691; x=1796947491; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=esgWOJjayzQLIORXu5M7hiYj6AR4O7dE2zhjOhRHhqI=;
        b=wnnOyuC/MuoWD+40/T+tkI+S/tpn2EmxOQ3X+jXDcM3BwhdQzw0UJLoulJINzbbztD
         BoRbrfuKcZbzqRAKZzoUJZ0hH4/f7CByBIvPVzVcudUAp7VZjFlDvopVMa/cNlaIZ0wZ
         qyIktDxl5PSQbf6mYSezarVVLW2NI1YojCtgtsLYwE+BmPDiSW/I1e6Z6C9Q8wGt3JFA
         PH/BOjbXnqyztr+5D98e7uXdOceV1Xsb7LadwFdMlah8jI77ppWKSWEYu+xdh/yi6nZu
         V+mKIHPKdadTGUIUKOcTxNhWCQQd8ersp6NeeLjDZJEfXM0boFp7y15cW8sDojpxvl6x
         P6Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342691; x=1796947491;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=esgWOJjayzQLIORXu5M7hiYj6AR4O7dE2zhjOhRHhqI=;
        b=jEUO+mOdbiAnML+6N/fr788n8Rdeth5uBRzaSaC7gQav+qkaOFnPR5dDVpUIPwTi4q
         NR3VoZ+ZUg+sd4HzlSblfT+Y3ZQYEzuOviECYsPSBuB9lDy9aPiwt5KADRh6zGK4D1x4
         6V6JQlDfcIZsf6yWuzyhlO3OdzP6TbEX8pIGQA5t+ykBZmfhpklPTW3M4ojJof6x5BSP
         c3uyWCr7L48rpczKmk1oC17pM+287vbaXJVErDyLTkkv7nXey7eJjgjpxsGw7Y/uRT/e
         oBq8Aoa6CNZ8kB/EmABrXmZ0BjfKs+SohM8+J02aKI9E30Ugq7g7DlXD5kyBmJHkrfhc
         3PIw==
X-Forwarded-Encrypted: i=1; AL+hErFAJwesrRz2nnSNcm/tNocBuf2hRzPAJdBvkXRrzqQJK8lxHzXURRxj0kh1DyvsWPMvNCjY54RiQoA=@vger.kernel.org
X-Gm-Message-State: APuU4Z87X6bU6JZtd3wCaLH3Iycj+4C9P+84Mmwn3jHRq8A7764RqtfL
	Q8yv9MLQ5FF+3B3Aztn+lOMw7PfMrY2nzJgFtssgUJQVSVEVOqpydlFLfOZ6mdMnGNwja6kBTOG
	rMv/R/wYgZ19KDnAFKL7TTPpmYd0v61g=
X-Gm-Gg: AZFdTZdvLSyLB9+W39ywYdkzM2ajBKNzIw5X11HkcDiWuI4FGcS6thbDiCTXD3OPRXp
	IJb0o6P9uzYmIssk6r0MHUzYWNUzziWkvXPlFzbJGck1t7nCJQdZ0i/XUeUpvJIFXteE7TOPeRX
	S4dEiXa2PmUO4wPAQn5dZnTnW3TQj3CuM/LxJpG2KWbYClPiYxDnWdzBcegkQY+xIC/LDX0aUv+
	jpSLTePIt/5O1YAfc0qPpv5/LYfKkrCFuSgxswqS2DpQIHXojcy9ds0ffaqOiMivWX+lCSQiKDq
	73CGMZmcIom7h9h14uHbsALv7ML5fUAB1r4ScJtfRJbIsEb3+tS82vXaZKNBkRkYGG311R0QGEx
	h2Tj89MpOd3jbRb5JiELPWgVAqZ3bim4nwQD7b2G/yn1KMox2uEv4VgHFB7tYYpryivZe
X-Received: by 2002:a05:690e:11cb:b0:67d:a3f0:7dac with SMTP id
 956f58d0204a3-67f6a41001dmr186388d50.14.1796342690915; Thu, 03 Dec 2026
 16:04:50 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <bug-222253-41252@https.bugzilla.kernel.org/> <CABhMZUVJjeNUwp_yT3kkyk1U+0MNw0_qF=RU39keKnypd9T2YQ@mail.gmail.com>
 <CACpBZmVWnoRCRmvLBTQ2T94NG5Vbyw6wkg5g3crbg1MgpSS6dA@mail.gmail.com>
 <CACpBZmXvVzT+9xS72akJm1vxHVO33z0E5f+FRpuvW1qovH9ktQ@mail.gmail.com>
 <0ec60b70-1140-4028-82fa-664463efa6d8@kernel.org> <CACpBZmVZOZ8aP8GXTGbk2mNqPaL37wgviUHQ9n8WX5RRiGRasg@mail.gmail.com>
 <723687f0-969a-45b0-83fc-fbfceca4e451@kernel.org> <CACpBZmUnb_ZV0WxnwwWhfkkv+JcSfNuz8=OGcrcANHPkA4cOng@mail.gmail.com>
 <db94e266-467e-41a9-bad7-1b541641ac1d@kernel.org>
In-Reply-To: <db94e266-467e-41a9-bad7-1b541641ac1d@kernel.org>
From: Kameron Markham <kameron.markham@gmail.com>
Date: Thu, 3 Dec 2026 16:04:39 -0800
X-Gm-Features: Aa3M54oipMgmqjkT3wNgLp_Yfgdje6gJsYP708KaOJg8zeozwh6XQZoqXh9cjVo
Message-ID: <CACpBZmWMpv+Uf0BfWAGsKWAfKWf-Og_OaOTujA1=F-5DH_peAw@mail.gmail.com>
Subject: Re: [Bug 222253] New: Dell PowerEdge R730 resets at boot since v6.15:
 failed disabled ROM BARs trigger PCI realloc, I350 moved
To: Mario Limonciello <superm1@kernel.org>
Cc: regressions@leemhuis.info, Linux PCI <linux-pci@vger.kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	regressions@lists.linux.dev, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, bjorn@helgaas.com
Content-Type: text/plain; charset="UTF-8"

Hi Mario,

> Right - but my point was that it fixes the reset you were seeing by
> arranging resources better.

Agreed, with the default layout it does.

> Please draft your proposed quirk for sharing and we can potentially roll
> it into Ilpo's series.

Done, posted as an RFC on top of superm1/genoa-mess:

https://lore.kernel.org/r/20261203-wellsburg-tbar-rfc-v1-1-ef8035ff69cc@gmail.com

It reserves the hidden TBARB range early on the Wellsburg LPC bridge.
On the R730 it boots in both BIOS configurations, and with
pci=resource_alignment=21@pci:8086:1521 it keeps the I350 off the
hidden range where the branch alone resets.

Thanks,
Kameron
