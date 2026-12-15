Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797369220;
	b=ZyJv4kn9jj0A0IfDSb2X/udfsvdqzEHCv1v2R8JhGN56jlcsOLiDPkUJbjYbZYEC1R18
	 h3BpJVayNhoW9iUgok/vMtotWdztDgUO7IefKIH7SAcXmyqTB0Sf0bQaKcoSozUFozFf9
	 mNMBo1/ZE0D++LWucU99Wql/uomc56kHYpApw8xsvreJDxBtW3T1r32NQMeO21A98H32x
	 YBr/PcBemQRW7iAgCAnJy7aLKckkVy1OH/uCnLVvXm4b7adi53qcJd8TYj19OMAIovNVm
	 rJ9oYVDkfhN6OPEyFiijfgy4PizokJICFpAYyWvnzJQBDb/Zkq2AyHMCjJQg9wdXIYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Subject:From:Cc:X-Mailer:References:In-Reply-To;
	bh=hL0eXJVhF5Nw/TVp3APe3kvMsMfOXCi6o5aebWk/mrk=;
	b=3NjzofJ/lVSKHioFqnoSx+2AjPg0Tp0dmbjs6m7Q4QlDdyD8Vt8uy48v0+RK4CMUm8Un
	 /Hy0P36Q996ks6lWJmbcuopY/5ldipStAQ7LVjeTe4imN8ZHVZLI+J5ch3A8iXiwj9Y8K
	 9jV/QHtHwGerYsrewYz3UAT+kIO2JkY7X7tKUGulBqgUvKjwHfr97bshpSnbEFIi7Gt2P
	 /VtQJVcJXJ+iYHvtHzOMAzCvcfpLzdYqYeul+v5YRGAa0tw9a3UnjzJW0bkB88meHnLRF
	 TuDDg/KQXKRcaxTohNuZR+nXG7kIGtQ7rbT0A7PcFgHdTqZrk6XBUy0QBBFA7BSNRkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dhA90fup;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644CD606A33F
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 21:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 644CD606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dhA90fup
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso786111a12.1
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 13:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797369219; x=1797974019; darn=vger.kernel.org;
        h=in-reply-to:references:cc:from:subject:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hL0eXJVhF5Nw/TVp3APe3kvMsMfOXCi6o5aebWk/mrk=;
        b=dhA90fupKJhpl777fLntF8WQD2fT/6I/v/mmO7D5iJXvURyNLvgaOClr6wxZY9Bbl9
         +UMIRZCx4JxbWWjFDaOFiNPrP3lH8IOORA7KhdNjAeuibMFBioVZyV9i/WNjNGW8gLzV
         Cshxt5uEiRInNiNEC3Jj5Z5uh3DxwXUTNXR/49zX7tCo3Cqa17KjmJnTjER599UwGKbW
         0WCjKKz/4VNuj/q3fKtfAwDEj2feXhsdzpgGdFvjOMn86+2/vu6+yQhYuIP+7HgQCK9T
         lZt9X6qmN+rTk752nnLHhktdFxMTqPFC7XIzc05/Qp4Nw7c9yTuLY6VU2l1+wZ4StOFd
         gerQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797369219; x=1797974019;
        h=in-reply-to:references:cc:from:subject:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hL0eXJVhF5Nw/TVp3APe3kvMsMfOXCi6o5aebWk/mrk=;
        b=l5zyVSeIpamwVL1cY5PgOt7IpxPvbY+bnHKEUnCF3wkpQGvpx77iI06jEadV2PAESf
         /fwk1notUxJmVSHV+xDIIhBUzKyZR2PAfleu+ATbijiNA4EURGoiOM3am7nrdCPrErCz
         0i20Ixw1mVbF013EZYgDrVh2+ir1KRAiHYTZ5UAak44TmCtTaF3w6UhJWaaq2c4Xz8y1
         jOtfaEsw8QLcfdaI7UOP3P/upCUQdROdyPQbm1eg9Meb5JaotsVpaBDWdAPzWrwtLGcL
         ULhMNDQ/oXMY+w69IrgXfBoWHGgfjCh8CiYImGLsWY/8+hPiOMyRvT/NdGMmTP8ZRRgz
         LREg==
X-Forwarded-Encrypted: i=1; AL+hErGR+TESMyOVLLXAsQuaMYfq1cxh4OAuFqN/mT6ADdugnlbZQ4axKVm1GQl+xk1MDq02XD3NDEvd7Qc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfgQyJZdHErrzbBUEsYiL7a6nM+oTmWybp89ZC4pBmo4dky6e0
	jbKTa1wAORPxpOhtY0ov7tcwCl+IQN5ol3Ix4VESoAHxfYa4EBeLzzL9NxQfcmBAHw==
X-Gm-Gg: AZFdTZeSKrobiOR/G3TRUPkkDHME7vXnrggaUKEv/RU4BgppCHaSUCfwInKZE9Hp8y8
	VyaK8QO+6tHlUwVKJhUgwR2BDgMlLpGYFlOnRjwoGLbgjz7WTVpHypMsvDInMM9zMYKpF6mG/hw
	kIHxWy/ncdKDfOWU4kdE90yKTkA9hh8ldiIFrf9Qw8g+w7AWsYOU11/GEX7dhXgaqB/FJG6Y51J
	gZX35JJnLlzpV/INmOg4/0g4rDEBb2hB8y95wY2/KvN6Y6z4yi1MITEsl0R9gx2eDFx7QGn/Nyv
	KTAcvTcFum0/MlyZQu285g1ei7KOSyXPHOEESj26urbQclceTreuVKNWMZ5aRWcCoQTLm+lNs07
	CXC377CdgvddkExyp91qHssqReiWAtXc8Vls5RNsIFKINC5ypLgiJWcQHhDMmKTv2SNe+VElgK/
	Jmbea25DHA2Ey3NcgROiJbj1ZyRznjovWTHcKG3mXrjNPya5C0QnWrMH+NbO4gcJtBSOpkvx3xw
	h3LBv74KzUV4ewGC45guq2ugTzu4nQ0EGXJcWnXDQXD879sbrTAi3Q5sUqoTVHPu4BVvIgWnNFo
	/16Oh7ems5Vk57EBMtrdN1DVD0CzJdQ/iKjyhfAZ74Uv1hpfDOehoHbONbHFDynBxvF7ikSl+E+
	tRz7b74UlGA==
X-Received: by 2002:a05:6a21:398c:b0:424:6b15:6a74 with SMTP id adf61e73a8af0-4285fd9d209mr59896637.39.1797369218587;
        Tue, 15 Dec 2026 13:13:38 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80e873sm342497a12.2.2026.12.15.13.13.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:13:37 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 13:13:37 -0800
Message-Id: <DNLM7NDCMQ4M.1EBKWQ5GYVPOV@google.com>
To: <sashiko-reviews@lists.linux.dev>, "David Matlack"
 <dmatlack@google.com>, <linux-pci@vger.kernel.org>
Subject: Re: [PATCH v2 01/18] liveupdate: Export symbols needed by modules
From: "David Matlack" <dmatlack@google.com>
Cc: "Pasha Tatashin" <tatashin@kernel.org>, "Mike Rapoport"
 <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>,
 <liveupdate@lists.linux.dev>
X-Mailer: aerc 0.21.0
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-2-dmatlack@google.com>
 <sashiko-outbox-269285@kernel.org>
In-Reply-To: <sashiko-outbox-269285@kernel.org>

On Mon Dec 14, 2026 at 10:45 AM PST, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] liveupdate: module UAF and FLB leak on
>   liveupdate_unregister_file_handler()
> - [Medium] liveupdate: FLB refcount underflow race in
>   liveupdate_register_file_handler()

The first one is not introduced by this patch, but the second one is, at
least in practice.

> Can exporting liveupdate_register_file_handler() to modules cause an FLB
> refcount underflow while a module is attaching its FLBs?

The file handler should not expose files that it can preserve to
userspace until it has registered its FLBs.

In v3, the test driver in this series will register the misc device that
hands out device files last in its init function.

> Can calling liveupdate_unregister_file_handler() on a failing module_init=
()
> path leave dangling luo_file->fh pointers to a freed module?

A file handler should not unregister while files still reference it;
that would be a bug in the file handler. For modules, the reference
that luo_preserve_file() and luo_file_deserialize_one() take on the
owner already prevents rmmod while there are files.

But there is one gap, and exporting these functions does open it up: a
failing module init racing with incoming deserialization.

liveupdate_register_flb() requires the handler to be registered and can
fail, and if userspace opens /dev/liveupdate for the first time in that
window, LUO can link an incoming file to the handler without the handler
knowing. The same window also lets an incoming file be linked to the
handler before its FLBs are registered. Built-in handlers cannot hit
this, since they register before userspace starts.

This requires userspace to open /dev/liveupdate for the first time while
a handler module is still loading, and vfio-pci and iommufd need these
exports anyway, so I don't think it is a reason to drop this patch. I
think it is best fixed in the LUO core, e.g. by letting a handler attach
its FLBs before it becomes visible to LUO, and by WARNing if a handler
is unregistered while files still reference it.
