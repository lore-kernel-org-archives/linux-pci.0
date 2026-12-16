Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797455798;
	b=U+40rqjWlL2VtcWHQpAIZIxD/PJvQ7Od6eOnf/6uQ+A/Lm1BHoMNBWjPoyu4ggrylVng
	 rx9PHIm5QQdId1rjnFQgulsw58XsPNJTj0iqKpnAwuVoJSaodNcDVuycTpy0+cu8TECdC
	 gxAP46FCgeH7F5+RkkX5MjLEavZ45QgJXc92uclFIOvIXWxd/OUVvyR4pJXRjtUptfw3W
	 L1KPmONkf3uz1c+BQXrCXCXzmp+xpiCQ6P58MSBbhnLLFciB0c+0zxeA6IIOAL4A3XQfr
	 RsbtcSvdCu8Pp2AYJZEpE0ypmDk/in53NDsa3NYQuwlQm4fMoBIOAUvleoFdQrxOZEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
	b=tke03FavAddwbOJ2nrX0fAW7bXE1EHRrl8b3DQm7VzdXGw3Zdmtq3E6ZmVQQ8G3BdUhq
	 UNhAWbdSJhPvDA+QLqSLt7/wwijV5m6O/a7Z/gXPwPOuarPyVv+7mN7dp/de5haV0txfR
	 S38TSAs39b6DTNA0KbFqQDcUrPRZm1326BLzqVc93DNbMn78ZNIrBNPGIgg80F7YT4cqG
	 nYX6h4YjG6WEWh+9xPtpI4VxpGBIDKSO/yzF6Ctbq/jDPLdolquzhNIVwa8jdc7tvP4Pm
	 4YwtUhGgSiUnbRlmH1DVnq7COqYISYqbsKXFS7/cuLGGkdW2Vrm7Ug0qs0/66KaRZ6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCll19sj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DDA606A329
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 21:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90DDA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCll19sj
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3596f18a8so263546e87.3
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 13:16:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797455797; cv=none;
        d=google.com; s=arc-20260327;
        b=kuU2xzyZ7nqxSDVeveLoVGlB7QxSA4ryifKkiJN9ocPcB/s+xLNVPTogrgjBwAKQin
         P0SNcsw7EETvrV3WMrkWeRZFZh5qwE2Glblx+yUajrtXHs29BHBGOK5V7yI5MOFJpYUy
         G8zlEOiSeC5yQDNfgPRQZUVrCihALR50ocCl6E214fufPmjr6R68FXyX0rFwzebnTfvV
         o2JcXC3TooiBXzk/87gKOzVAvhc0NLWPxXJe2vNb6xTkiSZIkP0ZvOErp6Zkt1wO1uwL
         qJyrCcUc2lOnpr49Q+igB4iSAxRDm4Te/htHGmpI1ElrehKVojMXf8EzOEYovImCE2nA
         cBRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
        fh=Qbh/6aCykpbNLAVbvp5KOBfwugqt7zxiI0jvtM+vgv4=;
        b=hw6bakqg+KHEWgmLmW6EHAgoXSotsNqZQPuHAIChLAvBs31g5kKQzU2U71ZlxR7Faw
         6YSUcOvCuTQtU5cUMR/UzR0Cz9fgCNnpAp93zgBh7wQ7Iu3B5AODkwkaVnEG/aac9+93
         gIIhwEtKpTHY9zetpQnXaCdGElgaTQ8BcmGAbRC74JGBGSfma4FRLsTSx9aRpnRPS/eG
         SIA0wu40RFg321rsaaYrzxcsueE7rG/hGVVKUB9FOM9iLUlB6Ia2eejbFkMBxFwJkwo0
         ABkXG/vKZwRIuqb64tX++xJ3fyGMORfNnzk/Y0wQt9114PN1ngtwo461idz/XeY1NuqL
         bS2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455797; x=1798060597; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
        b=vCll19sjrjmekOQZcEusdjs3f7tVNx6wGWIZaqTaKv5Fruo/8X4ayPcwX5I2PMHafY
         o0Ss6gyGIEDjPh4yzh83DhKUmYF+KIiuWq5RdRfF8BBZaxCZ8jbftT3ywcnbx2B2q+Mr
         ePG9rw9Ee1A/qUZGJM5TGWZH6mg1fv4mqB+FebK1jBJCGNHZFDiDdbAkcipl7Y5KaiJp
         nrCPhrc0I08dC1kpPOjO7rOLAwY0bDYaimb5xnU97cpdNOfRXG4PbF/EupHxfwcvNlot
         I/bV5JYaGvA/kM7SWFummiwh2CuEVpm3SQ6onlo8zuvomqkBlXLaC3lva17wHUxtM7mq
         3JdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455797; x=1798060597;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
        b=VXLTB254p7D8Tcx88YR4pehWsnK4Po9c+LBIet20KBqgSRv5mpxKx0VglTDC9yjry+
         BBNMfo7vuQoeQgXQRpx3lS22J2SlCptJa+OfvO9rT3bTO5cgnFELIttLDO24JmXQ/FfU
         O+5AB03WKv5/DYT2S6siIl3r6LB7XrNBSGhTPGCCg+g+f3BousTUZN1EzbJenVmCOhl7
         QBFq7vAzRUrqO1tEp8uhsNG1tk2koHlGsQcKVitd0/ThWIdmsphM+VR9+x9ymyb5Sqgy
         rxL6M/khmdkrKGdKbLCb7uoGRbppKd5IEFRiNubx9nmW9ToIfxlrtcmA0kKmBxzzkdFW
         zvHA==
X-Forwarded-Encrypted: i=1; AL+hErFtPhk7CFNrzSgowEOEyXfdpVkcXbX6DQRwqc7PdaSNwjUjWfZM4lSc65bFe+ebWtOMACXyD75K0kE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDKddQIja8gv10Rd27r6N1ABNMSJk/jIFvpCY8e7q4Z/nxKSpB
	fe/bw7ySD+BRt+NE/3l/f23JcLqLBHZ/7V4juGzAgSwC9ZTI1/AgrJp5rPoo30YHpJyu6c67mku
	8gUaMCZEvOl1Si8u64Qa/4X9Bl+5z5NQ=
X-Gm-Gg: AZFdTZeZ+y/RPCg85B+TmMXvkN9S4frMmB0AUEekWVLVfQl1hVf6+8F+TN+Rv1QhxoC
	PUnNoNi1X0XBW8K5DdaupV0E2N/RWvkz9a2aZc8Yg/AiUnemugHQrVcocDOnveD6PQIvBiDokRH
	jkP+ThMmNBc034T7OtTLgZJ4qeozBfgixCM5apo15NNtPPR+m7JCtTpdKxbYenY9jqn0PpqAvbZ
	6lqJ1pN3MbN+HIpAn08573aUFLct1cxMn3Nu6XBESuIQ0hdPY6bf5CD7730VQpAxgwBQB1p/J13
	oxW1D7Z/MU4VzKpHWdhIS0ryf+OeQyemiq9IulQlP0o4gyEqEPzsZgytYKs4Q32arwCvWhlJfPJ
	CP5eHzdDxxm3vFiDwJDv7QZK6TJ6LSNePOVkgWuiXutW3K42B8N9uOxiM7cU4cuRvYdXuZoewny
	09RXRChiv6ETFfO+hfdzqJr3FvhBY8G7Q7BinIy0MA7qR4p1XoIGFAYX92h6dbONk4mMA6wybOC
	aACB50cpL3AqH7fRm0Cz4CAyzSAdP1mEJJJvfHPiFG/UHLPRtxYB+EdlV47KINyP5PnIBq7Dbaw
	qLa/gwqS3judfKYHc8YzbjJB7FSyEdS35FTZJa0=
X-Received: by 2002:a05:6512:3e12:b0:5bf:f87e:3d25 with SMTP id
 2adb3069b0e04-5c54bce314fmr1131847e87.2.1797455796399; Wed, 16 Dec 2026
 13:16:36 -0800 (PST)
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
Date: Wed, 16 Dec 2026 22:16:25 +0100
X-Gm-Features: Aa3M54pCCyeCmmltWjZKkWg09LYS1Vl1zB3PxcbBjyAC8fMncnG54NASgfUBde8
Message-ID: <CANiq72kgBExcPkzZKTmuBFsUWVUpSzpsOsUmer6HmqaOuuvctA@mail.gmail.com>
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
> I leave this as a single commit as they look like copy-pasted from a
> single place, and trivial enough to be taken via rust tree or
> driver-core tree. I can split this up if people prefer.

Sounds fine -- if no one shouts, I will eventually pick it up.

Thanks!

Cheers,
Miguel
