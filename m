Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149414;
	b=itNCk5GND8LBdt272Xla16nu7S2exPZlIbKTgkEp1DrPl2hK9JeGXunRPtv2tDrHYyUA
	 Pnjf5Xo1CKF07FU0O3wvPMORC/sixbcWXDDs275oFT7pYQcJH+CjpOL8OnSmpTg4bDQN7
	 0/ZqNZLJYeVC5nmCVaCKLDyoqQpEjfEyUABGGyWwXsyZnUOSRIkqnL4+4r1cTNI+Rf0lI
	 gVWWzOpBIT4y66zsanz2Qi1h9HjUdbk93K2cI3EuOyTnJ/8J6cJsw4Qfr07ZBm4oyivC2
	 2zDnrDOxUQLo7mkU5VQe4bayQe63chZa6qMMF8gZCaP9j70z0bD/GNHmkPRas7FoH3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kxAkeZ2ZhcnvjdzcQhi5lfZfPnbKSvLsUgAosw+YLZA=;
	b=N2zmxavqpxZE+goP6W5RCRB5zcRZTNJ8WoHTi0xlj+KjxAw4qgijCeas2Hy4upVUC8d6
	 qa9pAeFmjn7C+dn1pTQAqKC826gtqaGbMhBAvkQeIuiMlQUofWX1hN1JaaTWu/HHlfbSr
	 CYH2QYBDoAaotViZS9iYD3Mx2ypr6b1vxId+o19lrq61ONyjh96vBoVIypkgFj9o2UjfL
	 l0OarzyyheWpprptp2xvJRxWdmO0+CM8Ww9VLv/gNLYbi6X4mvCx4dRL525orpV2Mgy2t
	 IKkJsMsiRle74a1NwBnWqF53KBqwEutwAL4xa4O2TffQ6gAp3MHkNx4ranqoa/ADZaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=TApRrHRr;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111B9606A31A
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 21:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 111B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=TApRrHRr
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso3553339a12.1
        for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 13:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798149411; x=1798754211; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kxAkeZ2ZhcnvjdzcQhi5lfZfPnbKSvLsUgAosw+YLZA=;
        b=TApRrHRr1eQKu+M9QTTEd+nwOY9N1To14az8wG8dPYITK5fr9Zkr0x5JmMF6k6xRsk
         56TdVYLw6qU7btBl2ZI5p70QssoMnjPequldAF8U4VpPOKBXUkf7gp3yY7YdLlj29Q82
         CAA7eqai8qRA8rL8OWOvChgBN5LmZSVsyiWYo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798149411; x=1798754211;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kxAkeZ2ZhcnvjdzcQhi5lfZfPnbKSvLsUgAosw+YLZA=;
        b=01SrUqHL+osTj6+pMNuwVlcJ9WxQ51y6+lt4OeGuLOya9lf9qnqOlFbJpUJSjuwk9E
         tch0Uw6O3XJJK2lOpNGbzMHl6tu2TK6U0whaW7z+bj6JNip2Jj8Ys4mxV0tvgyW1aNWB
         bdZn1foe36cyodepOGMrHXvCQGcZwSF7GFMlV3ism8dUd/wSRJVKFbLWBzfp5eXgwxgZ
         rme1jaf2MJ6fgf1Jw0rr+61NRGA6eWAGFPblIMDDIk97YSsf/8S+wcx+BfiNZiJQclV1
         8rIv7V9H8zuxGd6+jh5otOk19nb6Cl5KFiO31I7/nvI3sL5jJy4cOlusVOeJ5KkYw2MV
         Z+fQ==
X-Forwarded-Encrypted: i=1; AL+hErGfygB2lLcbxR88PqUhGho9pyBsoOK+SOCu94iJpI9e3SBvl5aBefeaWOr7sBa9nPdZptSdZbp4YhA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5Y4TPP47POtoR6fU5bQEH6ikfcpByiFl05tGCiIUnv5DvfOgJ
	QNvrdBSb3ztQNkaPnohCYqYMtQwjfQUnsf4M+fsByRlKU8qVGHTxNRo/cv0H/seqPYpj6GcrzAH
	8/qxJIiLAtQ==
X-Gm-Gg: AZFdTZcCpXK/h0bW+Wt1HOFww2eo1aOntFkpvkC2JCtvUyphBhXENUgFZ9lxr1L2JV9
	t9CX7L8L0c2pAG3tc7LNA6DiINsdHm/IcxM7z+NKFgy52/Es+NIyHk5Xt9bpVaS3EpYbVJUlM1w
	h7sAmyot0xKi2WZb2vuNydKCyjSfGc72IXSMzqEcyvMUW88jlh5Yvt/y4WI2kB/4UJLWJ1ROF9e
	DSNzDbsHnVrHgrhpn+ttcqvkX9CoNxXNB6FNGSSEuD9Ya774l11adkpjSGC6BF9YmRwl+VdES0C
	YfLjVMkz6SUuhN2lXnuEDPIKwvidNptwSi2tF39hZZT5IZ+cnXi0NpFEoPfoTWGLeD37a2GEDuL
	Z4OWsGwWnlhI0J8fydpcDJBe2SNLzfByHegGLxAd5KBCkO26EbU8Lt1AfFjLJv8S2FDTTw/IouQ
	JgPNGkuHI5tCz98GPPF3LPXDJfdIx+XkTxkPGuvm0AIX97qhnVrPRey5JpVdHPcDsUj3bp409YE
	GpW1CcpKwW4WEHDo6qUStnfJMWM4KBGYf30hXslgM5d58AY690oHExvvJe5NbpLgiaWwiJh2PR/
	N9sIGh9kmvHeD0nMK/t2bBudK3fG/IUclJVC7p9NkilsY5K4Zn589levYzkBM3JstqYG573Lsqp
	WLwOMn8h0MyLmu6KeDf8o7EoGtR6w71Otl5YaZs/vTq2Yqw==
X-Received: by 2002:a05:6402:2353:b0:6cf:f1d1:f9eb with SMTP id 4fb4d7f45d1cf-6d30055aa9cmr5578152a12.44.1798149411413;
        Thu, 24 Dec 2026 13:56:51 -0800 (PST)
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com. [209.85.208.46])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm3629695a12.7.2026.12.24.13.56.51
        for <linux-pci@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 13:56:51 -0800 (PST)
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so4898553a12.3
        for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 13:56:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEXUn/2eBJ10opolCFwKGMuWP9h7NCpQEiYN5WsC8BcZgN8JU1ANEDJqL8t/7vpCnZVR+4xAOyF3a8=@vger.kernel.org
X-Received: by 2002:a05:6402:280e:b0:6d6:4093:6baf with SMTP id
 4fb4d7f45d1cf-6d6409372d4mr1749573a12.28.1798149411144; Thu, 24 Dec 2026
 13:56:51 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223210358.GA4064065@bhelgaas> <CAHk-=wiFuSMO_+JfW6ZwNLambKxfLjfcA6cwkKDG+YRdey-TZg@mail.gmail.com>
 <ay1laqjLLcimnjYA@debian>
In-Reply-To: <ay1laqjLLcimnjYA@debian>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Thu, 24 Dec 2026 13:56:35 -0800
X-Gmail-Original-Message-ID: <CAHk-=wghfy2RVDUxwog6Dk8ewNj_mQ-NRcj9KwDaJPddt7OFOQ@mail.gmail.com>
X-Gm-Features: Aa3M54rRv6mRuYRKUleOM4K36SLI6o0VofcPuEDMItfRUKiT0sDykwrfgeozzGI
Message-ID: <CAHk-=wghfy2RVDUxwog6Dk8ewNj_mQ-NRcj9KwDaJPddt7OFOQ@mail.gmail.com>
Subject: Re: [GIT PULL] PCI changes for v7.5
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Bjorn Helgaas <helgaas@kernel.org>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>, 
	=?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	David Matlack <dmatlack@google.com>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Arnd Bergmann <arnd@arndb.de>, Niklas Cassel <cassel@kernel.org>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, 24 Dec 2026 at 11:22, Manivannan Sadhasivam <mani@kernel.org> wrote:
>
> The log in your revert has:
>
>     pcieport 0000:40:03.1: PME: Spurious native interrupt!
>
> I don't know the bus topology of your machine, so I'm going by your description
> of a device behind a suspended bridge.

So that's what I think is going on.

  40:03.1 PCI bridge: Advanced Micro Devices, Inc. [AMD]
Starship/Matisse GPP Bridge

The things behind that bridge seem to be just my GPU - an Arc Pro B50:

  49:00.0 PCI bridge: Intel Corporation Device e2ff (rev 01)
  4a:01.0 PCI bridge: Intel Corporation Device e2f0
  4a:02.0 PCI bridge: Intel Corporation Device e2f1
  4b:00.0 VGA compatible controller: Intel Corporation Battlemage G21
[Arc Pro B50]
  4c:00.0 Audio device: Intel Corporation Device e2f7

I do want to point out the "I *think*" part. The problem hasn't
happened since I rebooted with the revert, but it could have been a
one-off.

And I haven't been at the computer (although that AFK is exactly when
it did seem to cause problems due to it going into low-power mode).

Normally I'd do more testing and try to reproduce this and actually
make sure this was the cause. Not today.

So that revert was an informed guess. It seems to fix things. But
"seems" is important here.

               LInus
