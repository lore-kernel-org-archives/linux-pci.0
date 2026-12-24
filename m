Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132109;
	b=p/y68RA7Tr0aNsj8yPzQjkwxhamJ0p3SfIk1oeQYtPouoZ00lI6z7swL2QXjQgLvvraf
	 k9gqUSbzqBZ50/RS5Mtc/Xwz7NsorU8YmarpgX7SEHq5K05fiR/iIkiTasowunA7Tkmty
	 MehkSkomfUGJ6DheE2yAoT7p8tarWOdbrbY3IPPyL695M97DGsGWUYHAaU5Iod06KrUGF
	 IUaKeCIx/xcW/WzSu+Lvuj6Lpbb4NSHmhKQS9ZDfZ8iyJgSRtFmN+MB2aRO72qfPMARhV
	 pTfTMUz3G0wdCK+xmz56rxdRcF4ypUzEJU15hZJ+lgf7BlwgE4DEIcU5wHbg3fJVx6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=W+l4ePfGxV85GnjQk8u+flRlcrtvXXfWDFejYaJOx6k=;
	b=i2JnoEccrAAkwPNrZk7BEdN5bAWGiFCUd8V6bsBcfAgpSElclbIFIwmc9kPQrj0uQyS/
	 OmEDluUGr6+4Eyy5nMLmGfSPDTlcPetE6f0m4G08To8JahaqDPt9cPo1k72iMQ02IY6Ee
	 309qEYMXQwJdrJ5jjGmsKWKGiAtrzEWPTUJKHWBJEkSFF31n+GVIoRq2zrz0vVNLFBSJ2
	 I+Dx68jytvtutGwU1uxKsdRcdg9POeG7rMtI3axWPGkQrmHIJt2biRHh8vyp9ihK8hFOV
	 3vOUed5dUBloQ4ohvgKeTgGcGlETk5Gk6aR3b+d8x5pHhbqt1kPBzYHSl4Gtb6EGMaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=AkQ0pDsn;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EC0606A31A
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 17:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1EC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=AkQ0pDsn
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c599d98db65so401597666b.1
        for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 09:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798132106; x=1798736906; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W+l4ePfGxV85GnjQk8u+flRlcrtvXXfWDFejYaJOx6k=;
        b=AkQ0pDsn1hHrhkJ7IrmOpEyCOOoPbO0Z5eDVrRxeHwttF0iZAs3vwLVkJP+7nlwSJj
         ecvav7AHLrJTFVxYZrS9KHHy7mVHwdk08VVXIdb0B6ot0lp5c5VvxbMB90kW0L9KIoKy
         4IMCGPBhp+o/WM8oO1uFwypWRzGqqKLGva5JU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132106; x=1798736906;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W+l4ePfGxV85GnjQk8u+flRlcrtvXXfWDFejYaJOx6k=;
        b=lkpOdQ3EJ8fbDtKYuVFSsDY9uwb6m0nkRnhUzJaRVpG5EXEwexZvaxRaEPl2+jibQm
         OEZ0PHfPP408eDV3N4HageHHz5HaXxqFKo61eb7n5AIaK51jZJIaQvbF6246GG/bvRYn
         uObrDsRb3i81IVh0MzBTNnOzIke4QpUHlcx74PCiNum9rqeKoLDJ2QLKeZgirNJ1OTjl
         cYTsI8mo81PhHW8ponskbEO3Jh5Q1BnkEtdR7Q7CIK5DISfn8J5qegEDapsZTZPY+jRu
         fA+ttMkRmpAWJOFyJUxcOfkPTITlx0A94Iy6LAqZXjE9Le1QP4Ol63fc7vUNxjYsCCAM
         VNrA==
X-Gm-Message-State: AB4q+uHHyg83uNqplmqXugTrdK74RL5WXvOhzfmQiABc5ngQaFciaPcD
	RjEAdlYAcSnS2FWFp/Z8U5KYbU+eLzUlsEL/8osJjuqhJYrHEtGmLPidUdm9CQJXEjxU7XwnzkR
	mp0iZyX8=
X-Gm-Gg: AZFdTZczIW5zLcT8Yy93C2J5v9wS79qtb0lCbY/MQ6bO3BzNspHBHfG7w+A6W2KDa9X
	CoJRRi2i+Y9QfytaZ2n0iT/HzkU1TR6bSgC0bgBhd5UXIL+B4Wpnzb7nDIciMRgvH2OwO26qXCP
	/S4FRE0OR/b2bOO51S2S5Xe4VcOElKT1M8OpUmA9bDlSkFpe8Jbw/dTszKDty5+SX75jAKr5mcR
	Oh5rtVf15vMvL+lcC18k2KOuic/fohprccqPz+mTNJEL14/VihE2vjFjBEYa17Q2OrRzhtvp6GI
	hSbsVyPEO/hQ0PXXlqHQ0wdkgBontbrVlmWaNHIcPx9u7Z5ZoWj7Hj6jvcaxWxNO+3Z8wqUgb22
	zkIVhUnc4e9hYRB4dSZ/VWWNT+TqU7dQpFEnGtFkzzXHRkfO3TcXszp7gxK/hLNhwQWHkHk1srC
	eyfROHDK+EpGNiFyEjifKxjdi/mzdbK4HmkU3L4AmdixMMnFKaMgQoKZjjng4Zk3mtGkdpNqBnF
	kz49B+G+8RYV2F0jKfmyALzsrNMEFX/sXmMAEW6X6VgYZJktIPPxf0QvnLNUUn9zPEcAfwZirRf
	oDzxrnuuM7/bFR9Uu7pUQqVqK4GSO3iC91mA1MQ6DedEyWIE7BF1SdZhg+lURBID6w8p1WbcyET
	xHcpa2zNcqlXCHNCTHiUhBqcCwA==
X-Received: by 2002:a17:907:3e0b:b0:c59:8939:43e4 with SMTP id a640c23a62f3a-c59ea811697mr608146866b.19.1798132106203;
        Thu, 24 Dec 2026 09:08:26 -0800 (PST)
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com. [209.85.208.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec13sm451031666b.79.2026.12.24.09.08.25
        for <linux-pci@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 09:08:25 -0800 (PST)
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6d30bdc64cdso3360031a12.2
        for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 09:08:25 -0800 (PST)
X-Received: by 2002:a05:6402:1f8f:b0:6d3:7958:23b8 with SMTP id
 4fb4d7f45d1cf-6d379585189mr5167852a12.5.1798132105423; Thu, 24 Dec 2026
 09:08:25 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223210358.GA4064065@bhelgaas>
In-Reply-To: <20261223210358.GA4064065@bhelgaas>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Thu, 24 Dec 2026 09:08:08 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiFuSMO_+JfW6ZwNLambKxfLjfcA6cwkKDG+YRdey-TZg@mail.gmail.com>
X-Gm-Features: Aa3M54p9KwVxSSzMUq0vgtIJvugidTpCk368bYqAO7U9Z5kBHOkYgApXfOtYx5c
Message-ID: <CAHk-=wiFuSMO_+JfW6ZwNLambKxfLjfcA6cwkKDG+YRdey-TZg@mail.gmail.com>
Subject: Re: [GIT PULL] PCI changes for v7.5
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	David Matlack <dmatlack@google.com>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Arnd Bergmann <arnd@arndb.de>, Niklas Cassel <cassel@kernel.org>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, 23 Dec 2026 at 13:04, Bjorn Helgaas <helgaas@kernel.org> wrote:
>
> Xianhu Tan (1):
>       PCI/PME: Reject invalid PMCSR when checking PME status

So I did an emergency revert of this commit, because it *seems* to be
the cause of problems on my workstation.

Normally I'd do a full bisect and verify and do more testing, but it's
the morning of Christmas Eve, and I really need this machine to work
and do some last small things before shutting things down, and that
means that I did this revert on a strong suspicion rather than any
truly solid proof.

The revert commit gives a bit more details, but the gist of it is this:

    What seems to happen is that the PME comes from a device behind a
    suspended bridge, so reading PMCSR returns all ones.  That used to look
    like PME_STATUS and PME_ENABLE both being set, so by pure luck
    pci_check_pme_status() returned true and the caller resumed the device,
    which then clears the PME.

    Now it returns false, nothing resumes the device, and it just keeps
    resending the PME.

apologies if I jumped the gun here. Not great timing.

               Linus
