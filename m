Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668900;
	b=UXAJCP9TztU8v5JfNnk1gkG9QPq3iP3QvnY1Jma46zdMn/pkhhwSWa+V6WjMygixLEgR
	 xIAGqxn8RCu6tIP2G1RQ21F6YZ6I6KIzk5b79VsfMx/cAkXUBKVQjTMz0Hk1i9Fjwngdv
	 kDc1tI423C8HfwETKQ/X+A+fLYrE7uYHHAMLyXzGSq0RpcVeVk0yxlowL8SYutDzVBh5T
	 BGh/4bw3JhvDsUv40ZAgtn5uc07DUZPyfibfYuhj6lqn8rY9mU5mHVWkDsLPa4LG13D4t
	 Mq+SXKBKkIv/4/V0dFvaAXuIv1oreNi7I4QMQaGerOl956vCORGWXjvn1qp/MxbrJtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=B4y02iVM+5sTJd5vB3pcgE0ycsv7+tyfE9hz92as3qY=;
	b=236ygc7S8OIHI1B5RP1CK9835/gMMLhRO5w+KGBbNiPlQ/hEc/gkC9VP+t+yITg9irug
	 8WYC+tLfSg+TK+I/9YMCiYaXDT01Op78DNKc/1VzMYvJCCzE4iGMtqyth2rPuZVpa40Ub
	 TVh++jpxALGbhlt0KGQxshiEsqkew9+LAZwDzFVla4QRCtrITZQz9gvFVJEtkjgXaJ4KT
	 ZzLM8sAf5ltMgYyQ6Ytuhv7fr2Tictl1czS4i331oOwxxgaUEdEjKNop8LnGQpKB46W2R
	 CZ6SzCHipGkl5SDlmHpONU31fRAXMe5SQqKjHwKuoAvMS9X9aGRwf1xvj7dENKYvl9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P9KoPiZk;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB638606A31D
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 18:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB638606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P9KoPiZk
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so1576361b3a.0
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 10:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796668899; x=1797273699; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=B4y02iVM+5sTJd5vB3pcgE0ycsv7+tyfE9hz92as3qY=;
        b=P9KoPiZkJXhlznhDOW0Kw8s5vfqF2BP0renQ97iPkH+ARA/1opvATzJNANPPwT68tO
         DV0P6StcxpVEwr4MdXPvc/yo99gi+/MIwvtIW34TNpQpcACCNokj5GouJ7PxSG2/QzO9
         w/xRw/VKxuSf2we6RArAMtV5LzW9pibygGZGq3vxb0CJIkL2VfhZFq4AteOxuVdjRYh1
         IHVOT0Dc6CUmAGpF+sDVKipYVBA4Qn6DjxzoTaBdIiT8P1UztjnUUf8HJCWf+VgGd/5R
         10XpLVylu/LUDKIMev42N6Iqr9ro1wv6BXXJkm0IHm/ARb7g9Qj5BFpEQiMEOuWJD52c
         6iBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668899; x=1797273699;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4y02iVM+5sTJd5vB3pcgE0ycsv7+tyfE9hz92as3qY=;
        b=f20ZcvR43RelQTiRIDPXxAM4HEgcp0SBKtBAZAeElbqMNM0gWhotafTyvPJZwYFKh5
         PH7thzvUsAYNKjFvgPh7WaZXKIhqjSn1JVRxpjHhB9mFozGMvWAae+JNdexRaWutUnoS
         r048sRvEY2D3/doq47hgiH+79n+PpQMmY5cqsnp3uBzEZ5Jjl+V2GVWDsrgeOn3B/m1F
         7/n5//Z6l8m796VXpACi5vn8+QY4Fi3OkZSJmv/t6vnWa1E8FrkJDEi/Ohcd3Lt/tv7h
         0qhAedSa1ifvGv3v2Fjo8IcV5b1FPDQFhi4DqZ6m7eWPIHWq/iQdcKKiLpASLOzXI+VM
         8y5Q==
X-Forwarded-Encrypted: i=1; AL+hErH9yyIemlwJgyCC0knASf+W9CAqh3Fvq1UKAGuJuTTFztNg9eJlfrKigcCZz4Zb4A5WflXpCl7uSpQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRArZ3nyNxJ7kr90/OA5CVbZSnjEdNZaitk0pq0m/80XzmsXRD
	iY2cR1mEIAWbLr5pMsGg+nx5YITYwQ+g0YXkKQBkKHIE7z2HpVMVppZ1xLoqLs1hOg==
X-Gm-Gg: AZFdTZcxcRefCTaKrZfPNGJ3Ui6Z6mdAy4m3f+7dfyugLZih7RbhcacDXdQP8gWV8/D
	z8D9Hw4Gx8yhO7L32T8d5KJAIu9jTtTzAUzRpFgv/Ln5orVr42UErOpCVkDvfWTa42SD88sNabW
	YANnS7SQ7uLqiCIJEhsA3hsOxWQdC73uIjGNg5PcfGkGxWJ80QP3UTDab7ujhRu7+K5Noe8lWR6
	qcS+KvNjXNn5W4V0Iexx/y61hchiSocuLMgmN4KT/fGmZcW24jXXKlFUD5jb/28npODaiWZ8Jq2
	qVle59lLQUx6nbBSjBnbJbCi+L4LE29FOPJ/8fzLpcxg98ZQ5UugUJasUQerOJePOkA0jqw4vEl
	uJidMR7JUTSIeVKm6DNrWjlZMBD5b9cjrDUWfTmkURzmjUPLj/ykMblUQO58wCQ0lYSJ8ladgow
	zvLifskdvqimI0q3VECJCKF83W2Rb/F8RaTB3CgNj2xCiQBXHsbMO9NQfgIJqQjO0dMWzrlXPdf
	84clvnnG7MPLQXirMBGYHL0AooyoZtce3WtHc7yM0faSYD1KTxIzOa3+jYWbPKfS9soLyAKc9Rq
	oXQKs0mXUrt7k/R7V/qHJZsvNbYyFDoyYJVztYa77PJNJwalLpnjs2oQjdawq3EH
X-Received: by 2002:a17:90b:560e:b0:3b0:a757:e372 with SMTP id 98e67ed59e1d1-3b5e068db22mr10289026a91.47.1796668898533;
        Mon, 07 Dec 2026 10:41:38 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bde0d4dsm406715a91.14.2026.12.07.10.41.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:41:37 -0800 (PST)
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
Date: Mon, 07 Dec 2026 10:41:35 -0800
Message-Id: <DNEPYWARLRC9.UNUN3Z0Y9OQD@google.com>
To: "Lukas Wunner" <lukas@wunner.de>, "David Matlack" <dmatlack@google.com>
Cc: <kexec@lists.infradead.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-pci@vger.kernel.org>, <linuxppc-dev@lists.ozlabs.org>, "Alexander
 Graf" <graf@amazon.com>, "Alex Williamson" <alex@shazbot.org>, "Bjorn
 Helgaas" <bhelgaas@google.com>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Jonathan Corbet" <corbet@lwn.net>, "Josh Hilke" <jrhilke@google.com>,
 "Mahesh J Salgaonkar" <mahesh@linux.ibm.com>, "Mike Rapoport"
 <rppt@kernel.org>, "Oliver O'Halloran" <oohall@gmail.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <skhan@linuxfoundation.org>, "Vipin Sharma"
 <vipinsh@google.com>
Subject: Re: [PATCH v2 01/17] PCI/DPC: Allocate the DPC save buffer during
 device setup
From: "David Matlack" <dmatlack@google.com>
X-Mailer: aerc 0.21.0
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-2-dmatlack@google.com> <axKnTqO7TXbMx43H@wunner.de>
 <DNCBFUE7MLMO.3UIPJ2Q4IDPXT@google.com> <axPPWzneNOTaBbiA@wunner.de>
In-Reply-To: <axPPWzneNOTaBbiA@wunner.de>

On Sat Dec 5, 2026 at 12:46 AM PST, Lukas Wunner wrote:
> On Fri, Dec 04, 2026 at 02:53:07PM -0800, David Matlack wrote:
>> My plan is to keep reserving DPC Control in pci_dpc_init()
>
> I'd be fine with that.  An alternative approach would be to allow
> multiple calls to pci_saved_caps_finalize() and have it reallocate
> the buffer if necessary.

I'd prefer to keep a single finalize. Eventually I'd like to fail
creating the pci_dev if allocating the saved state fails, so that no
code has to handle the saved state sometimes not being there. That's
much easier if every allocation happens early during device setup, and
allowing later finalizes would make it harder.

>> and have
>> pci_restore_dpc_state() skip the write unless the kernel owns DPC, via a
>> flag set in dpc_probe() and cleared in dpc_remove(). That keeps today's
>> behavior of restoring DPC Control only after the DPC service has bound
>> to the port.
>
> We've changed this cycle how the kernel decides whether to instantiate
> a DPC port service:  The check at the top of dpc_probe() is gone.
> There's now only a check in get_port_device_capability() and it's very
> small:
>
> 	if (pci_find_ext_capability(dev, PCI_EXT_CAP_ID_DPC) &&
> 	    host->native_dpc)
> 		services |=3D PCIE_PORT_SERVICE_DPC;
>
> So you don't need a new flag.  You can just check for "pdev->dpc_cap &&
> pci_find_host_bridge(pdev->bus)->native_dpc".
>
> Those changes are queued on the pci/aer branch:
>
> https://web.git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git/log/?h=3D=
aer

Nice, that's much simpler than a flag, thanks.

>> The one difference is that pci_save_state() would read DPC Control on
>> every port with a DPC capability, since saving reads every reserved
>> register. My understanding is that a read doesn't count as modifying the
>> capability, but I could gate the save on the same flag if you'd prefer.
>
> Either way is fine, but perhaps checking the flag is more consistent
> since you have to check it in pci_restore_state() as well.

At the end of the series, the saving becomes dead simple: one pass that
reads every reserved DWORD. I'd prefer to keep it that way without any
per-capability logic if possible.

But since native_dpc is set when the host bridge is created, before any
devices below it are enumerated, I think I can get the consistency you
want by applying the check at reservation time instead. pci_dpc_init()
would reserve DPC Control only if the host bridge has native_dpc set.
Then the register is neither saved nor restored on ports where firmware
kept control of DPC, and save and restore need no DPC-specific checks at
all.
