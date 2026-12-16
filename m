Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797407808;
	b=HJCNzKAooItBSz7mtLVrW5aBt+FMNma/aEpkdHxmMLLdGklO5I+M1/pV6mPCNJ4kdtbw
	 E0FhEfWrnF/mhH3G65S01cbbDjIx9fdjVN8Sx2qTcL85MLoj1o++SngZDJa+N+Fj49Jy8
	 xxOIeJ/CiHLC0d48kSDp49je0ES9d9Pf6ccCHv/kyYXvCyYPIGSwp5NM1VV5JxefNAq+w
	 P8BvYNz6f9xKjSWwrJ4pED+NALWlV0hr3ri4tGSi9lPzid0LQSL1nKRXeAiczWMohTute
	 L5fmvWCKor/lYzk+YsEMu5r8RzPyM6Cj9mf+N6oCHpggD2Q8VdDSeKdZIflcl4Sjc0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MbGNVb8UFozWboDrqaV4rs+Sjs6Vwm3gDK8C/RKbSIg=;
	b=jOt2aJUXW9lTndJsi2YbteeBhD/XehhuX9+/HMF9cvwh+EiuIrCQvC/gZqg3avhxv/go
	 358y2iot+DA+MjBIuSAh22KOYcTN0hq2QBjNjOlhoZdOYUfNutPXNdCuMRuvfk3aWYftE
	 /Ka+MicSPKdBITP9jcf+Tetyk7I7U3sDHjfwXO4ks8Hiig02Z1hTOFZOjR1VENNT/qkgk
	 lNHtqA1V68gtvk8yyQQLp9XrJTJczCFE3VkfKKGQkVWjyzH9Bt8cK+11hQ8IZpDHW5AoU
	 J2YEqinb5hAV+dgmtqdiKU88RsxjWsBT7OMbtbdADb3Lrio1Au3gx8RMwk8uRUqVM/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PPQacvzp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3FDB606A320
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 07:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3FDB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PPQacvzp
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0621eec70so15139155ad.2
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 23:56:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797407807; cv=none;
        d=google.com; s=arc-20260327;
        b=jZtkAYu063kISTLIvZZv80uyxOc/q2Pl0mx0taZFegCmkTYhKcqPaHSwZBldO36Upt
         C4mgK7/V15DahQk6K0JsOrDvnpIe6XLpSva5ke7SKkZAT/t7UhmqTz86ICU+mCTfZXFS
         wieo2Y3cmbiTUQGulROvbYCbdwaOS1tpl1QMGiYGTczq2mxWQKi20kxuhJbS3fcObY3Z
         P7SDXfHDTgJ+rMfnD1ia4SqZSTBr0dCr5Q0Lnx+jl1VneY29fxf5xwbz9GaUEkp80+fR
         vrwyZSbNEWdl/fBNXDeU1ZEvbgVERHXSR/8ZC9zoi/LiokOcbvD6UXFxICo8tePvx3EK
         WGlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MbGNVb8UFozWboDrqaV4rs+Sjs6Vwm3gDK8C/RKbSIg=;
        fh=eME0xSkMqL3fZJ9kAjU0D/VjJ+gjj0qgWnocxRf0v+M=;
        b=sZEAQ0Uk/qUMFbBVYDQEoC6TkH/1mhIifIE1g2nl/NLIs959j5omTBtq66xkuNuO9p
         LjfA9FTPKHO4lY6JZVTX0CLBcKBuumK9um3u7EclXvppN+or2fm9SHlt4d9noDCe67nf
         NOYPL/OxxfKhpVWHThXpXuWiYXsvdW8BhdkX/PXKyGfN1GYCSn1sAb9fEJxmcFFzWlNy
         jqL9HJgHL3Of3egcmSTtIy8S7RvB1oUYY23lol4R1CdGaV8Wda0+sI8fJW4RZLIktpkh
         Av9bZUOQSj5MhOx05BaWNuqlfYwltvnbHVEdkV1DmP6ZXDFA6F3duWqB+3889cUBSe07
         oniA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797407807; x=1798012607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MbGNVb8UFozWboDrqaV4rs+Sjs6Vwm3gDK8C/RKbSIg=;
        b=PPQacvzpY3RD3Po5myj5Cyqp7urhxkfLQ/EkjJA4TuSg3QwBHfqUz1DJeE56HRYjDn
         buNC7Y56uXU63gLBp5JR7oQ6xbYdX/QbtyI5HF4yDks/UaXAJLk/YFxTUB8bQ5+u42Yd
         fmOFOqIASAZfgiXOlqGhnt9A4BaVR/+jlqIatlkUenuIifT7hv28vGRlnhcXiN9BBwhh
         U68ShiQpgkgNVFqHOSzzUXxfde29vGNMEXD5I4Afk/vrK/ldsNpoMYPbon51SsSTcqb6
         zg7YOoUBq+WUaJhbEpv0/eJOp6BAMwNdkjn2SN6ViNjzY4GwZkvpkTHiyBa7siRfyYxZ
         uNSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407807; x=1798012607;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MbGNVb8UFozWboDrqaV4rs+Sjs6Vwm3gDK8C/RKbSIg=;
        b=EQBrYbVx9/aHSuNFlfbauJFq2Z+lss9nQErkpnE9mXJRPyu+4rnrlUXjRVbAGuOld6
         3Trddc3PKewc8uMIez7EGYvzjIA+xTWetTt/y6ZUtfvETEOvrMmVwL01GTdpfM+6jTNZ
         uZMV5mWEM0JtQdrvJ3IveEz0Zs15TP7oWLOmWiyj4GbQDzR3nrJSnTbW8w64SNwOUodt
         UUVkO30C+YuC02laIBsVCDdQb7pXy/JSm88awTpBMMsnhLv99rjmMNq6wufv7dribn1+
         KNSil/UdXSIGzPNDhOO2My4I9SKYQjpChvTbQUd7cLcN6niNyjSDRi4aGEHT53cvWLPs
         LqBw==
X-Forwarded-Encrypted: i=1; AL+hErE7CSxoHT5eHUUVYPf0KxmdX4Qhg4e+pIVjbCHhjvSru2zZVfDfkELVb/25G0tWAu+6KUg+rwKmGE4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUiOO9c1nHX0loilr6q/MohkPLDBy8NUSX7RN0LyLITTo+fS1y
	J9gDy6D646FLQjT+UrmWXXBxNW/zziska55bOrGuatlpk2L7sfLvcxls/kjTmwo8b23QrZkBIHp
	mxhzBrneWzKfTHhkMflg/FlplO+s9X+C5eniM
X-Gm-Gg: AZFdTZcI8iB9QtK1Gluggazn9iG5lXo1ngh728d1chnAGWtNzzA8RC8sg76wCCKTj0L
	XWKQvnaXHBLlUawgkOteikDF7TWdQTpI/1TgDMhnmZlMreZm/2J0bNFL3jZ1kHH8JrKA2bv+A6H
	XH8s/cq5Ato59F0eP0Y7EClC3JKuKqURrmkZlo0wpqNPlMIcMXRkfhf5MQMdbbkcBBAuJw7T16M
	Pa+90iQmLY1J6jwytGbZ5qQRM5gof77cTGFeVUFNCHBccvJXpvYv9hF35cacH+8OZgtwVpfZkeM
	jnG5iv/4L/BwV14tw6odS4wqcYKE7q/DujMW/7aud1EV6rq3QPSfMmZWedRy84jnS0xzRhnz2zV
	pNWRvHqQc3CVfgiucqaxFugVVSMqi62nUtcAM2VuP/9xZU+gbmMsTkciarT6fIamCWl8hXy5ONp
	nnpRTOHbp9qHBqtg==
X-Received: by 2002:a17:903:94b:b0:2f5:2098:999c with SMTP id
 d9443c01a7336-2f520989a75mr14180185ad.10.1797407807028; Tue, 15 Dec 2026
 23:56:47 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215135626.83592-1-kartikpanesar@gmail.com>
 <20261215223110.GA2617130@bhelgaas> <CAFgmXy0r=dav7xM+EkrY9p28uUyEQ9V6bzXCU6qNf+u91J=EkA@mail.gmail.com>
In-Reply-To: <CAFgmXy0r=dav7xM+EkrY9p28uUyEQ9V6bzXCU6qNf+u91J=EkA@mail.gmail.com>
From: Kartik Panesar <kartikpanesar@gmail.com>
Date: Wed, 16 Dec 2026 13:26:35 +0530
X-Gm-Features: Aa3M54q1Ss3Smbm3AG3vZa4d3he6ZxCIZ6gfaHoyW0haI0_UVlBxGzKW_3EYMt0
Message-ID: <CAFgmXy2tC+nOKWS44zXrP9oYO+=sdvkdHVJ52FYMJsGPvLPjRg@mail.gmail.com>
Subject: Re: [PATCH] PCI: Fix unused variable warning in pci_class() with CONFIG_PCI_IOV=n
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Logan Odell <loganodell@google.com>, 
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes, it does. Sorry for the noise.

Thanks,
Kartik

On Wed, Dec 16, 2026 at 1:17=E2=80=AFPM Kartik Panesar <kartikpanesar@gmail=
.com> wrote:
>
> Yes, it does. Sorry for the noise.
>
> Thanks,
> Kartik
>
> On Wed, Dec 16, 2026 at 4:01=E2=80=AFAM Bjorn Helgaas <helgaas@kernel.org=
> wrote:
>>
>> On Tue, Dec 15, 2026 at 07:26:26PM +0530, Kartik Panesar wrote:
>> > Commit <ae43799529c4> ("PCI/IOV: Read VF config values that need not
>> > match PF") added a 'rev' variable in function scope in pci_class(), bu=
t
>> > it is only used inside the CONFIG_PCI_IOV block. Witch CONFIG_PCI_IOV
>> > disabled, this triggers -Wunused-variable, which fails the build when
>> > CONFIG_WERROR=3Dy.
>> >
>> > Move the decleration into the block that uses it.
>> >
>> > Fixes: ae43799529c4 ("PCI/IOV: Read VF config values that need not mat=
ch PF")
>> > Signed-off-by: Kartik Panesar <kartikpanesar@gmail.com>
>>
>> I'm confused.  Doesn't ae43799529c4 already include the change you
>> propose?
>>
>> https://git.kernel.org/linus/ae43799529c4
>>
>> > ---
>> >  drivers/pci/probe.c | 3 ++-
>> >  1 file changed, 2 insertions(+), 1 deletion(-)
>> >
>> > diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
>> > index 833ce364f880..ee35d83bba6f 100644
>> > --- a/drivers/pci/probe.c
>> > +++ b/drivers/pci/probe.c
>> > @@ -1899,10 +1899,11 @@ int pci_cfg_space_size(struct pci_dev *dev)
>> >  static u32 pci_class(struct pci_dev *dev)
>> >  {
>> >       u32 class;
>> > -     u8 rev;
>> >
>> >  #ifdef CONFIG_PCI_IOV
>> >       if (dev->is_virtfn) {
>> > +             u8 rev;
>> > +
>> >               if (pci_read_config_byte(dev, PCI_REVISION_ID, &rev))
>> >                       rev =3D 0;
>> >               return (dev->physfn->class << 8) | rev;
>> > --
>> > 2.56.1
>> >
