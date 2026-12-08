Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796727183;
	b=nvehPbRLyR4f0WpwQeIIUjhMOkBmOTetPSPicZHuKo5B6WT9akpl88cEh1QQqHhOPBlf
	 dbyPqTBJyUMifvT61x2kvpD9UcA4ip/ZeBZJUV+xSEhH/C3rMGSzNUW2L4lT6zjRYyzN3
	 YSdv5bnSBHxujSKhbOVKXejGOEgz2vbgIjsYy5pA8gOUbQeSLcdPIE5+3LJ4+yMYHYWTL
	 SY3MqoS0apZx+Dhk5TiX6L+di00CLE7SOhieXNiW2WGJD/gMqlrDDIyqxfWznY/vuFXKS
	 7OkpUQxIo+OJa/HIUIIfjo4wGyeJbHLbMJU68Pgvh/42sFQ/ySqZ0v0y/Rstwj6kcuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Y6F204cyIve2ZaV5TzfZE0BVQUG4BtOwNwaaEJgUzOY=;
	b=lX8a3jwdTzhMKyOW/E3ttfPZyGubnGfZS1v/oF3bkHHX3zbH2pYk7P6FXuECQj6BXHrT
	 8UL1UsDXtxxZCfTuixZA7+DjInZKNOTJRQE6J3oYUVgAvJw7zt2oZLDjngtRJrbadd85a
	 GHsXbWD8atkcT9GWJRjbvHOrlCsjbwXZH9ydwCz7+8D8Kbw/ek9w396gt6BGCX5zCA+gy
	 D/QiywTyXE5iYcy3wQKfJjyFhjv7abVERWKXEof60jLKp2qk7/jKAeo4mxSnZV8sugSj7
	 jjFdjirnFIosUhkS6VlKuMK2O74qBIZng1+rYkQoAwHPfmtrJ9XkWrtL56Hv7b0OUgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ImQUvikk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72CA4606A31D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 10:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72CA4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ImQUvikk
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b01d6c2194so3024471fa.3
        for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 02:53:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796727182; cv=none;
        d=google.com; s=arc-20260327;
        b=hioxGe7Bx56c7EWx27xUOscKnBxJjCfgYNDX69owJkgpx8EYR6lBpwfh9aTur7WBgZ
         cjOLrc9FIBCe2FjGToLzJmKIAujtSkBIavCdGkwH6D2I1lulSdCzOakDP6DWp5DJWqrl
         HtXVD56bYM5DjaVV6wJ5+PZkQ0cleWaKexnx+/2bSc5z6ZvmOQ/u0phUnFEV1MDQ1iOr
         xLmQkIKCDw570jcJShvGp0G3Yreb5aHZaXeanZIu16oHEgl6yjeIDU2eKz3YozpHKBUf
         kHlz5xwRm9kBdPUAGnlF/Af3L+kxHM79Q6g4ftB2MzkXYeF1p8GPtdlSBFyb3sdQ/Vok
         0mRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Y6F204cyIve2ZaV5TzfZE0BVQUG4BtOwNwaaEJgUzOY=;
        fh=NtCcn9azcAI/i8dTUixbpO0W7n9XZktSTsbKw8e2F60=;
        b=TsNWXL4c6HeerK0ZHXTi5LBmZz6gcmiRfQpZLXXK8RXTNXHNkP6WPixRV/NjJAXEie
         7T/c6K1XH+WMOH5cqgvHNDZBmdwKVwo2VAhY4wXdCjJ9182qUYPHvnsQAvOYoPh0KKIY
         ccama4NQ3BnK4KkvYU9uG6oBNOuiVZXz81+VogDfTNLzR9GwkThtX3FzeT2meD3YnNL6
         Xr3Dc93gA4BE1eH/eaDu8pjxBI1Xy7Svj9Ff4KBW45YRiZHM6fYSfr23hzHYnjrt09AN
         KrqVkMqajF5SCzllY20OlJUnWD/cQJMmVU3gwnDbalybpt2Xyta12QU7WX9YQbzQJlaP
         a04Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796727182; x=1797331982; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y6F204cyIve2ZaV5TzfZE0BVQUG4BtOwNwaaEJgUzOY=;
        b=ImQUvikkGwEOMwuXrxdovJN5XOKAtR9SPUo5K9FMA/uxdpYXj6IQzyM6wCMXSkN4v8
         bq8i6AQIM4/YOwXV13YN3kKlnezer0TVgiD4jfH0Z0IUHYjevUn9HdqO5xi2/14vrLQu
         OibLD8GLUuT0Q0zjpFYCa+tjko0+T5NsGGuc2W8+MkLtYriGfi7sDBOMM5eATHZzqC+B
         CRcOAzqqreMwicw7IdFs3mcoBwtfBkYHfmtroKhtEBcTZ4/1G5IsvbgxQiEnCZZl6+9W
         RmMOwEWyXu3Q6UUEbaM5ZwevfZ5WRcnIf2tx5IXZGCDMCrCg4qutBoaoubWNdJlMGIhR
         RIzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727182; x=1797331982;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y6F204cyIve2ZaV5TzfZE0BVQUG4BtOwNwaaEJgUzOY=;
        b=Cm1iMgWopKuZ29NCdB8gFAiXOV4Z0slT2Fr8mEjtGh8oYw+AMSOFGC+UwjTmJc7W5U
         XM893p3zcBIT87hME1VNorgDKcnrlEA7vIOPXglmcgvWpgKVGgwQGahSwU2twyrVVrR/
         sM0w4IC0/XfO0yhi1eToCVVqiDq+er+K/4CUKZJT28H+eTpWSzaw5roV+K93nj7VSTqI
         l0fIkUJGkkJ1E+43hMIgCqGbNeu8tESadaPGHbxdRDq/xkZ09wWzhWtTy5t40C8v5sYE
         GexFGE1FX5RQHzna/aMyif8yo9FL+Afc/r20iZ3qn/jf6d5wJLJkzN36SBrBuU0FjNRC
         A7MQ==
X-Forwarded-Encrypted: i=1; AL+hErGG9TBm1ZIyUrfr2t7dPE6wlQmR1GAiPHq+hc5pOA6cyOl5c4sD3SxEabYzrU3Ufd81bULgoQMYtDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvllt8P5LwwDEh3vyHmv9aFUtfeed1Dfn8YIEsJ71PnYGoD1Un
	fy8eWeDKzNX2E3aV5Q2hsk6MakWTYzvqLbzxa/YEVL4Pq9ucj1c7ITgkUPrIXX6R2VZkhIK1hXX
	log87j6ErCLj/qVVM/tpgDMjkTQNKf14=
X-Gm-Gg: AZFdTZePvEtgABwsPlS+Y1l80Q+O6RFxoqPKje3V20Ds4PsEnSchJD1HhWl/J9OH2vn
	HTsAVUXejwbBMq37e0kT2Ylsc0CgtHgGTPh233K0ftBVMObq6d72DLCqQqFFrqJzA1ikXqVGclH
	3kd5/pf3EKHgA7DrrDuGrowx6Ss/sHIIhaNdBWfTt61Y4STLoRDGpTb4h7UbrboFg0zjGyfAMo4
	Is+WEeXoGcvcfHUF6WRwmYzGOKXpeqbLe8QUDI9M3zj6z8cszj5LWX1hHR/EWrqOCR/cDa3+Mij
	l+M6nqp1D2A3lEQJOqcuH/k7dLOS8eR8BDr0RzSsufpuD/0ZbhWY500eB0SVbpFlPVKk/tF47Mc
	1tClNuRNWy2uWatoJep2JETdzNOs0RJ0kVUsSCiidjAGERz/RXbbTTG0kY6OeZqLn2oyo4cEwjV
	uqsOSpdNGj0o0/Irz/TYkFu9qHBBBZyK+3v39LsOLDt5S7H+I/3rCAc8D4cGh6cmmlECh8Vsil0
	IovsYd/M8buXKxssdJys7JZ1FFr7hhlsfEU6GKnYWY8oKp3H7Pp62r3Xgu30TUdTKkXchF6Zwtc
	4pW7/kAo8UCcEdR5lg==
X-Received: by 2002:a2e:9cce:0:b0:3ac:dec0:158e with SMTP id
 38308e7fff4ca-3b00df59d1bmr22655201fa.2.1796727181459; Tue, 08 Dec 2026
 02:53:01 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-dev-num-v1-1-a1b907bfd440@garyguo.net>
In-Reply-To: <20261130-dev-num-v1-1-a1b907bfd440@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 8 Dec 2026 11:52:49 +0100
X-Gm-Features: Aa3M54pcQhZxzPEXAT2rIOaBxKJ6cimI7Cd36TXb_QxL0UdR3MjghKCt_GvBDF8
Message-ID: <CANiq72kAntqRsFqoqN1MO9WvxhAgzoQyqfuqZ80JWvci_MtssQ@mail.gmail.com>
Subject: Re: [PATCH] rust: num: remove narrowing `uX_into_uY` functions
To: Gary Guo <gary@kernel.org>
Cc: Alexandre Courbot <acourbot@nvidia.com>, Yury Norov <yury.norov@gmail.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Bjorn Helgaas <bhelgaas@google.com>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	rust-for-linux@vger.kernel.org, linux-pci@vger.kernel.org, 
	Gary Guo <gary@garyguo.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 3:18=E2=80=AFPM Gary Guo <gary@kernel.org> wrote:
>
> From: Gary Guo <gary@garyguo.net>
>
> Their functionality has been superseded by the `cv!` macro. Thus remove
> them.
>
> Signed-off-by: Gary Guo <gary@garyguo.net>

Applied to `rust-next` -- thanks everyone!

Cheers,
Miguel
