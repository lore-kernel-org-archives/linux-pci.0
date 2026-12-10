Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796928366;
	b=AbkIyYorptI+6PtabrZXmaH5lmPzk4HyHHVOuhUc48nEhh2q+d7v7s0MASqpS+kdpxwc
	 +W852K98AcwrDgbCkCP37peIZP46nCFR4JA57huz/WAkCVTsCuyn/pzvmAR601vbNbgF7
	 kxFennHTbT4bwus+6qjc4JwzS3EaTthySmz4LGQJYRUB53S8QSlvoCJ9wojZZxh8Li23O
	 r8GX75a6f5xYiZeekaAitvoE0+Mi9JC67BfGeHBcWzP4ivPbaOgY/cVQ0rR99RfhfWkNQ
	 nyS8r5OBAYiN2XXPS9NWtlSRVmikr4SHV9FP27pVuTQu7v38v7IjXyPl5xlIymRvxcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
	b=kXak227rqexq5Bw5Av1epG0CQ0p/K3Jq60Ciu8VSnVVQ6Dg4KBN7tzlVkdOGeobDyl/T
	 ARie8OGSl6a3/iGAW+23nHogGtFyhQWBA/JuE3XlvjW3Yi2kKAYEr5tpe/HX9BtGhUk6J
	 y23mZtksVT2UNzyG+O0rt6MmS40V8AgFGtSfWcN7kNxJQ2lXJ8hCAVIyv7pXcrBfzk2do
	 tPVMLkv/aZnGUdKrEfZ8A5N5yp1FYGm1VJHPu3ISeKC2lmi9J5x+/vagYBbt9LBFPQQJp
	 /A09xbxUPwn5EmoRyYs+ltDbioBp0N9FyUeqMJ3arE9jPjJhJR/LyZnOWkFpLeN3mAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qcza9e/G";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B650B606A327
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 18:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B650B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcza9e/G
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b02a46b889so150251fa.0
        for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 10:46:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796928364; cv=none;
        d=google.com; s=arc-20260327;
        b=D+Y3SDxLFltZTV+lh8Z+CR3I5KHy7c4ZW3wIUkZ2PmlVAE2xCCAEmwYLW1sXmI/b0k
         ztL8Oegmmv3Hm+f3lJueQYNpv5ocad+YTudINltdyzaN9i8pB/7rgcDXgkFMzn8d385p
         uUABBxQqpq0QqeoghGBPGSKLhRc2Y9bBZqwrLzjJEFqilQd+Gw7M1ngjTI9hL23u4v1o
         qPd+LI9EbSffvSGhLz7QCiIRBTwtIYWMsTuqIPwjw+TTrSZrLdkmivAcof8KRVBOxeQE
         VPmev7fklV+p/1QhOr9bjlEKHpD9JDkw2eM5KHNfHc2zqz+lbl0379VTm1LghN0+cEv0
         zK5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
        fh=tGXUjbxEsqXnO6f4ikM1E3c3k2iDsrvgrIunJ5xX2zM=;
        b=kMYeRkGieFUE9CX7O8s8tfCQMImIjeyLXAMEQLxglif3XQTyrwowHPpUjf3AU0/xjv
         BQSAAQtGKF1LvXu/gLDrOiQJL21jDf6RaZmUT0RZYXLkWNMfDqXrSLHD/XVXtr+F7Pwi
         jgO+vEcYQWBOUWDWkGDbRJ0QbQTs4SFsVIwUOVVWcb3qXTKliGIQtY6hMYnRHQLQW8nO
         WP18gX9oK6y1Gy+/eIgcBEK8nQN7yafafdebJdHzX5291scXRNQsuEnyVXwJdWTHUI3T
         2CDGi0L4uw06XgFytxzINNuMRMnU71NdlDJCSTppWGqRfya5GR45ZIYt+X5xyD7OHXYF
         whOg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796928364; x=1797533164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
        b=qcza9e/GolaFaUA32ZtC3Uxk3O8hUMWuw3HNXTghR0jp5zxuCvnQSVFm4B4ap4Bt5a
         j+jFw/lkrvtTq1HQF5OKW+E7/bj4wlcdgYjnzBtttV/uHqbYzdrGBcwHS9vRzk9K2A4W
         gT76KRHrDNffyA8kX1uhZolVYjVlC84vHUHo/K29iFFg9/p6YPb50tbsyevG+DIuZkOw
         8CCn6zcuw3k+yLuVklI9s+nI2AvmWRZxtxEqvJPMXC2izW7pUHWMuRXZXAMNNAzDnVbT
         9V5WkgcLs2yrKRo15WwgMk0M2P9UA4xK2eCbFIJgDBt/bkFE4cxHeYS9505gNSckyyJv
         6d4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928364; x=1797533164;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
        b=ebmKpQ4LWUdJmPJXwEk+pU8lnoRo0IqYMhOIZT+yRusx2TR279UE8vkcqzRZIG9mRS
         1K974DzdzXIZAvje/EX3NGNkulzxd/tYhY2bv1QjJFoPlhN6Va29XTer0O2Z5SRQgpDu
         K/AvbadPRilh5xtJj2cH9lUdsqGQUOzgsTCp8IJY/3cHURz3QJIVMavDPId5drfQ0M0V
         ForXNMWEkpIWw1rmFbsyvcr+k0GItnh5Mw0RRMRgreLojuorWj0EjR+Px7Rtwxsj7ChM
         9zMW9hzFaMEANaZVIwUbYmfcI13f3eiZkAm+0XpX05eurIu+L6jyfuMeSl0jW5xkEaCr
         e7xw==
X-Forwarded-Encrypted: i=1; AL+hErHBUqG26qBib8JaeGGIFIlM+/HpU5vjT3V/ML3aUB+SFT6wT7QDUJOraHaMyzJM4Mkl3uWr3CqSsKg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsR4FX1TA/o9qOIY+HOxMQr1nh3tjr6XLiNshNjJGwFdWGlEM6
	dEEWTiHC9mh8K8rbDZJ1lwXlzOCNXL+TmwpPwrTTY6DK765Af948197IUSGuAPImMICXH/uMqvv
	UT9+z2gK7cAr2oePyCgdtIuQpDmS8cV4=
X-Gm-Gg: AZFdTZems6U3MXZ357TcVNzBGKjz/TGwD0ZLlofFERfFRnoKxneTh1Hc1Rgxg0w3x7y
	cv+AOY2jMmeGQ1+XmhA3I5RE8nSYH7ffrJX0RaMN4iAAFBxKs/bYg9sPbAAmwHtrMfnpnRLwqbt
	7Co7DKrannk7Nygd8QBxekKgu/YF+6Gn0FXpuv+l6d8ZSXM0SllmJxIRd3m2La2tusHTHMg+3KJ
	oTylctA/mOgYHpO4+D5mjNNr77Ydy+/Rjv7lotWLaJWPjqiamf3gmUrbmWxSZodEusQu20y3FG/
	srPb2dcrydEk/ftIcVzZhpmAF3u8Ohs6P66huFo3w9UgCTNLsSSwQzZ0JQsMZZZp3YMX+ay2oEp
	fX17YtFXi1j8BZXxt/OEuqmOmthsHFISHmvPC0Fv1tlPILj+TJ3kTqDTicujH7IToOaGuq8BB7r
	EcqLKPcY7T97GwWbrvGwt7H/1QLiMgG2tLhg+00f56wPQRqRRlZFSvE/rGMpbeG0Z20Sy1xPNyd
	TWyaTRQfC6vC8dsPCe1JPFP/OFoI4GyoldqfiQ0JwjnuD/btWOYc+4xy+o4B06rVwCClB2IJmRT
	B6dzxY+/o7XeVOFiJRo=
X-Received: by 2002:a05:6512:3b8e:b0:5c1:57b6:c731 with SMTP id
 2adb3069b0e04-5c5053f26c8mr52998e87.0.1796928363753; Thu, 10 Dec 2026
 10:46:03 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210154611.2648364-1-xinmengs@nvidia.com> <20261210154611.2648364-2-xinmengs@nvidia.com>
In-Reply-To: <20261210154611.2648364-2-xinmengs@nvidia.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 19:45:50 +0100
X-Gm-Features: Aa3M54qYQaq2gP2n-WcIzAl5VspcRjUbmP50TBPONy0ijr34lCF2lHLHply2TY4
Message-ID: <CANiq72=pQOHrTYdXFPA7DE57LJiTUL_wd=-uL9vx9_pE8ASVKw@mail.gmail.com>
Subject: Re: [PATCH v6 1/7] rust: uaccess: support bounded forward buffer traversal
To: Simon Song <xinmengs@nvidia.com>
Cc: dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, nova-gpu@lists.linux.dev, 
	linux-pci@vger.kernel.org, alex@shazbot.org, jgg@nvidia.com, 
	yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, 
	airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, 
	boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, 
	lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, 
	tmgross@umich.edu, jhubbard@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, 
	smitra@nvidia.com, kjaju@nvidia.com, alkumar@nvidia.com, ankita@nvidia.com, 
	aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com, 
	linux-kernel@vger.kernel.org, zhiwang@kernel.org, zhiw@nvidia.com, 
	boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, 
	work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, 
	dri-devel@lists.freedesktop.org, peter@colberg.org, 
	"Liam R. Howlett" <liam@infradead.org>, linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:47=E2=80=AFPM Simon Song <xinmengs@nvidia.com> wr=
ote:
>
> VFIO PCI drivers need to bound user-buffer transfers delegated to C
> and traverse device-specific fields without fetching preceding bytes.
> UserSlice should cover that use without a separate VFIO buffer type.
>
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Reviewed-by: Gary Guo <gary@garyguo.net>
> Reviewed-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>

Since they are public now, extending the documentation a bit could be
useful here, i.e. for which cases one would use them (and/or an
example) and what to look out.

But that can be added later:

Acked-by: Miguel Ojeda <ojeda@kernel.org>

Cheers,
Miguel
