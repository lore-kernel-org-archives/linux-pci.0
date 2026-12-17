Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797495876;
	b=XB6HHl0lWolulyG2JnYqQ3uJAdyHLtbFLLI87cqGlzZWOq6I13Il0l+Y0UgqmhwatBPE
	 gReph7orQIEf5ip9lG9xNF69yIHFG5mdhIlYWtA4IcHLavolh2m8NF/Ijpz9MPt9HIdou
	 ItbFcc3MRCtEzxaBca09axA2Q4kTjaUpXmfEqevt67GR+2GirAFxRHFe4dZEkk5AeOt0Y
	 QV64N+trym6HDXpPT6KF2E1ho7KvVmt/cOEWkQXh9NoOR+I3I1annMqkBbkDQz92Zllfy
	 v/XlYTX9z1FvqHt8VWPsqdEzaKafZC9PrCvK2m/6nVGMa2tZEYfrfCKkA9f5Yoq+7uA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
	b=poZjgZSjiCM+6wj4k2s96byXfOGE3dcvN20dgZ8QDtDj4NJSl3ctEolsBpkiWHbvnDwX
	 w+O2YS7RDu6CsYmGahGmYDSxJNWcUdS6yQ7DqcPXaXHwJKSF6WDnFn2SMAnPOUevlHxNC
	 xtQWrPlxSaKIVUeZ0Pfl1YwIdEHhcLDPhfVrT9+lVBNELIZSv2w4WeP63hPY/oIQSnY57
	 N6EyB9R31/k50+o7JKrDsawckMI8PTjh0ZrVzNkl/qOvfjJz18qZarwe6VWV/fioYVCxF
	 q+Gt4W4sBYOF7jzDGImO+0/iK73erY4OL4XdmheZjgzAmCBY7Cbt/0KHKNjbAxmqr2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xANvnS+b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 686B5606A684
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 08:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 686B5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xANvnS+b
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b028238edfso647511fa.1
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 00:24:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797495874; cv=none;
        d=google.com; s=arc-20260327;
        b=ZOZqkj1etrgj0hjWaVNTa34KVaJXDiVbf+mEE6MgS5KLF8ED75DcyMBc0j/6PVJKhc
         meRquhx3mRMWlpqFDuUIaktjZl7UydsOjLOmRxIqkzkTxY6HYPFdGzHfCJC3YPvaXh5J
         o3gg2o7mKZSO/qN1PtSUHZ06YIWr2HwRCGgRTG8ndR0GWFLcixbu8v/kOU9oAvUZt/N8
         0NboNoFl9m+iL4+PTyYaOX+wemdJ+3TlqTum4s2OvjDXhXFNmi6TKbJOGb5wtxzz2qpS
         zXbO9Kn77cSMVorKurJQSCz+Wj1nyauUFTLoc8l29T80aNsc3HfRYKD5NM9lJhhkwgaB
         jZpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
        fh=2O5WvkcLR170R8HiCFmXkaAG2xKdb9C/a+ZXLNmkMqI=;
        b=YnhgFn/bPKPPxEErI9FoDutLlFwAzxqJN9iBd5pFW23mr2/DvbD2hebHFcnkC9LSHZ
         4NVSiMmDHc88VA7IQx7+u2xCGiTcmL9L0oof1kQlt8t5l3CgYbUg/Xr3z2pobeLH0yfv
         UuTRaOyb21Payb/fHzoaAl/ya8VoOCO58OGdVdwdR/pLZ4T7jyZN9kYSL2QgUQHglHNW
         HpRe7fXzTNKD2FpFtEhFY1Vm9TFf2Qyc8HKGCMZUxLMjv+q/6RAceaSjhzd2vi8uTneM
         p9Nava+j9NWHiY5elSuz9Ns7vqSTLXE4AFAApBqdnF45FpJKaIU08z+FkBhzfq5mrVt1
         zTWw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495874; x=1798100674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
        b=xANvnS+b95jqf+lz0PrriQPA7aYnomEAKcyCpKN26y7pTOWAuLAh6UYujiWmQq7wld
         waRJEF9O9Y9UgiEpAToQeS/UpcnV3sOye1RqpUBtq5UDTbdB5Ph3JunrtQHBkIavV11c
         rYPoawH3fbaTPDBnwK3TBUktZc214GrX4RumNknUh+nz/1uCXsUTyT9ShAfX0Mn5kUKo
         TyYmCnJ6do81pGebWvsjmv9bNZX/QaG1668oDbJTEG2jfA156be0i072BVaQCEerIyf5
         7Yzs8wE11se64HOqpyqRKhPbrmqikSL+KeVdaZmFJ105w3Cqbte5v3f/vh6mc8oS9x00
         FWwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495874; x=1798100674;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
        b=yFpr4T96Ya/r6wNgBFmCkB3p1DtNqp4Dhcam3g6aH5XDaAUjx7olKFRIp/btQGKkIG
         e7IeOG0lpXc/Hgd+BE5hQpaDtfLS3J35rLOnB2yEnKue5qyTlu/BMwHbZ+IaAteyJi39
         dYcuic4CCxwsl0SK0TfOzaKplOQobWPJ8xzj075svBhpMBjfAIWhh2eUIJ8ZZcnZ1Sx9
         tHCylVHnJqm+Q3TSanPwHVMK7dn/c8q6eprneJsGHuLY0EfkQo6R5WzNMg+jDngWx+3J
         aUvkyjt4BDQdssp5PAS5phKXTk0UNIwCTqnaw4NqpzT2npFaH9k9IAJ3Ld77dWN7YFUA
         vBSQ==
X-Forwarded-Encrypted: i=1; AL+hErHmBVx9ZcT1CXSQFXikJYMfUlKYWvEQg3bmDQshu5nOJhcuuPZbySbKdQ8WYAlQs6tandFmnnJbEbY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUi6p6BECefLebR1avqCUtmd+TSxHn+YFlnQFLfH2thO+UBMYp
	krJMHiGw8MilgJwkELa3WN1MRJcPM24EAR5M4cbkMNPkhQuY29+Ic6V7ObfYfnq2VZUe5z+xlRw
	n9wF6EkL71lO6HZCJyoxZt33EYzvYumo=
X-Gm-Gg: AZFdTZfX3hqM23uCRJmndr7ndLyyHyD56qoJv5lKH7zf/exfMKXObec0f2zmQiaeh2y
	GEmJLePTy3px65a7uJU0+BoDqMxUBoqYJs2cYw7BlHSBQo4ngZFLzLGXiUpPwa2jX/hpfymoHs6
	K/XCpqP670vnHRLrOT6PhQAdCdLjsR/QtunFGvSzMugjwENWcOgBPdlksdxmTerOGrq3GBYx8K5
	DZhHiXDHyPrAOhZpgPN2WurHcEXoftSyXuTivORr7FMjq69ATR89sPpzKSCkgi4jDy40gMg2GWl
	61mt7XTMmWsJKedatZN58eB4FNFN35ISq+u2zI1gwpetjL0BGg/uatWqpis0tah0AAeH2cjJC07
	XuRZddioyvbT7SE9r6ueZ8yC5ND1eFVCmUqTiiA+BInxRYGCvXOD9HX0it4PTyaXPpeB4bjAo/G
	6wvpwpod/+GHcERzcsWMuLUDW7DJZ5xY8z8HODzz/uSSSGS/52xEjTZbpvMkcnBwM3yx6hpt57t
	6zRvKZd77eFuSPkwGAEYQ8HJ/7vCXIftTh3txeRJzL3Z1o7AOCT7x56CzaVSNQQukhMiEcbE08I
	4zFFQi8jOh5zj4LH2AU=
X-Received: by 2002:a2e:bf07:0:b0:3b0:3bf2:dc4d with SMTP id
 38308e7fff4ca-3bb9ec6a0cemr1877281fa.0.1797495874336; Thu, 17 Dec 2026
 00:24:34 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216200806.1110049-1-gary@garyguo.net>
In-Reply-To: <20261216200806.1110049-1-gary@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 17 Dec 2026 09:24:22 +0100
X-Gm-Features: Aa3M54q7NKPcFDjLU3dKJywA0HhKMmROkPYQ1YvFltAI9IFi3W-fjCBGIIEenMA
Message-ID: <CANiq72kG8q6oqsS7ddx09OOAS7NRJ82a=8_g_J2jmiPXrQ_8OA@mail.gmail.com>
Subject: Re: [PATCH] rust: doc: fix incorrect rustdoc indentation
To: Gary Guo <gary@garyguo.net>
Cc: Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Bjorn Helgaas <bhelgaas@google.com>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, 
	Markus Probst <markus.probst@posteo.de>, rust-for-linux@vger.kernel.org, 
	linux-pci@vger.kernel.org, driver-core@lists.linux.dev, 
	linux-pwm@vger.kernel.org, linux-serial@vger.kernel.org, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:08=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
> Rustdoc strips shared common indentation from code blocks. These code
> blocks have a "///```" instead of "/// ```", causing the common indentati=
on
> to be zero and thus the leading space of code block is not stripped. As a
> result, the rendered docs have a spurious leading space. Fix it by adding
> the missing space.
>
> Signed-off-by: Gary Guo <gary@garyguo.net>

By the way, I requested a Clippy lint for this a while ago, so:

  Link: https://github.com/rust-lang/rust-clippy/issues/15023

Cheers,
Miguel
