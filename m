Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031056;
	b=2lm580GD53YqGzwKTL44zpbHZrQuuwZROjxXSE3ffGoHAKX3HyOtfWUH+u23SYNbZrdh
	 Q2BYjwN/YThReJXZkhL7GfIbmHq+IDuUgd/XB7nux8wlsiDRqPJRmplECcVUZ9gyyIbi5
	 F9g+iiIrQhbKYFlTuJ5i1R0cG2nf7s+8/ZaQJlDrN1jHPvbEcepTVmJNbdblroDh6sT/+
	 xusM8I7ZsIEPSTjupNfp7afdgMWGA3eUnfrwiBDe5pbd9Y6zvCOUE1ebeEZBoJo5CINs7
	 tqy1wEEKrIX6HuutqiW+f+9CQnYthwmxLwYShdbpCjKG6fowz/fUZ4wcKy1aT6HQb5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031056;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=z/ixRK0c1Xi8GHFEQhk+YSjBdSf8IMxjsUi9ITACeso=;
	b=bB2iSRKMBgiKIr0CuQquI10vZolXVC97gg0YF/8NnY+pUl6VQMSJTn5qV+o5Tjz8H0Jy
	 U880TBVrY8N8BamynZ/DErbafU6ds08jmKmj6YhGsfzk3L2ll2BRXaUDaTbiNbQ8+udcf
	 svbOcGuPa0PtWlFIx1c/T5yp+YKQr7KuarNzlzmOT41X951TUazFaEGk9DLGdtLzbQkUc
	 CPanHkEmy4uxletjY4RHveSSnbKMWlgn/eSeULKogEY8sSsgvYu7tiERViRtwBk4MD9xL
	 StQj0yAo88DvIvKTXHmh7RrDAk8gXXTKkPmUeYR23V3BQUoF0QuiUH5sDPaz+7UyiwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DETNjAuj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E17EB606A31A;
	Wed, 23 Dec 2026 13:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DETNjAuj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E2D01F000D9;
	Wed, 23 Dec 2026 13:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798031055;
	bh=z/ixRK0c1Xi8GHFEQhk+YSjBdSf8IMxjsUi9ITACeso=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DETNjAujtP2Mh7GDZn2zEBvK6RCV6DQBaC8i6eJ40fx9VF5OK7pYyqnv1ZbJ4Z++S
	 DJAjxfV7gEoKSU1xUN4Kw2CY2Nrxk/FWBPtkQAbR07mMllZFrZ6UNuP0GBf0UBpRGJ
	 Wr7Z4f5bzuhK+8KeT6P2XrFBaJMrnNQKxRJzy9XXTdeGCQ96HugLP/1vOyncWrNCeS
	 TeCQsUe9Mg9jgOJXbZRE8IUzl70XPkgi1SFl2ZU+pWzXPE968J7+WRUmVD4+YbT/eL
	 EAXLz+nTr1ldhLDSR23o5r8STQ1ZFUPmBgrbHMy6hrhzXi0xmJ9nghTtq+19oMGK6Y
	 fH1dR9LQDhRxw==
Message-ID: <0e44c958-3a49-44eb-84aa-f64901bc7d1d@kernel.org>
Date: Wed, 23 Dec 2026 07:04:13 -0600
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] PCI/portdrv: Allow quirks to disable native PME per
 device
To: Lukas Wunner <lukas@wunner.de>,
 Mario Limonciello <mario.limonciello@amd.com>
Cc: Mika Westerberg <westeri@kernel.org>, Bjorn Helgaas
 <bhelgaas@google.com>, Andreas Noever <andreas.noever@gmail.com>,
 Yehezkel Bernat <YehezkelShB@gmail.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, linux-usb@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
 "S, Sanath" <Sanath.S@amd.com>,
 "Natikar, Basavaraj" <Basavaraj.Natikar@amd.com>
References: <20261222-amd-usb4-rp-no-msi-v1-0-2edac94e0a1d@amd.com>
 <20261222-amd-usb4-rp-no-msi-v1-2-2edac94e0a1d@amd.com>
 <ayun4pfhXMcZKZ7c@wunner.de>
Content-Language: en-US
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <ayun4pfhXMcZKZ7c@wunner.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/23/26 4:52 AM, Lukas Wunner wrote:
> On Tue, Dec 22, 2026 at 11:06:46AM -0600, Mario Limonciello wrote:
>> Add pci_dev.no_native_pme so a quirk can keep portdrv from binding the PME
>> service to a Root Port or RCEC even though the platform granted native PME
>> control.
> 
> Could this be solved by just clearing the D3hot/D3cold bits in
> struct pci_dev's pme_support field from a final fixup?
> 
> There's some precedent for that, see pci_fixup_amd_ehci_pme(),
> amd_rp_pme_suspend() / amd_rp_pme_resume().
> 
> It would avoid the need for yet another flag in struct pci_dev.
> 
> Thanks,
> 
> Lukas

Clearing D3hot/D3cold from rp->pme_support won't work here — unlike 
pci_fixup_amd_ehci_pme() and amd_rp_pme_suspend() (whose goal is to keep 
the device out of D3), we want these Root Ports to enter D3hot/D3cold 
and wake via ACPI GPE.
