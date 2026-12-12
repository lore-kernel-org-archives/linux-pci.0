Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041623;
	b=usDmMalzkwkbaKghj1liFvfNso+26bpaAgnFSxI2Hb+zmVa+Q/GhWvr5+8yDVmgMRjkV
	 zH8X4x0JJNz0IKAn92+YIqMvAP4GDH7R8UAaA4tQmZaGjyWvvKjKaD19eqi0WK1YxNteL
	 v/2kdvyEcZbV4UHUZm+D0u49/Jy/38Aa7X7T6f8XpjZ5alc1rfbxXCbQmu4ugJpBFOvvy
	 iU+b/mMe8EMdZzk2x5smpRVCLInQ0dm6M6AvnasYrU8Q8diHv5iYuyV4J1fplQIVhSCxb
	 ogXWrC1DRFXkSUNlCD+ULqyZmgimUDkfyw8xTHg3BTF5SefsMrWd3YMeWaBHFEoEKfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=EyR2BNG5YXmW8jNsFw+0zxj63ds8jHAnlJnt3w7WHl8=;
	b=m+p5TRjEWjo7AHtVtLWZ9RwKSl2k2Ud/V+Fkf1uwyCpJZEUpjKfMz2lFrihgj9/GO4xa
	 2sIi/0wdtsMz4WXEAdOsdhH8cyhE/r5UghD6fBJjD1qAQNsSicAmv6cfvyHg0YogQcwLw
	 7PyMpKoJTmWzb5A5YtHL4pe9MmXEjwrKZyn0rZlU+QbTWFV+mh/bU97FnpRJYCVsEHH/9
	 Brt06zRp6EnDjDOJyolUkNkKrP0zWoui7pdKnqjoQGcor4CaFqG0TounqJw+hCWE3vqnV
	 CZRTRIEEZ05u1it/AKokxK3frgHjMyv+Rjl/yjPq0AHVAyaJ0XlrhgWbo3fRhIcSewA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADHFqsnm;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB21606A31D
	for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 02:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEB21606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADHFqsnm
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce16b3e3f93so823933a12.2
        for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 18:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797041622; x=1797646422; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EyR2BNG5YXmW8jNsFw+0zxj63ds8jHAnlJnt3w7WHl8=;
        b=ADHFqsnmRignFkVd99Gz45p+fIzCfCBQGxo6Yev9psxrz7TdTU29D45YOxYNJk/DWV
         ixDjKjuekqr1+1OthnX2y76dWE3eMHgs7ksc6VfXVbgm0MXUv2i+/IUxiLlJ07BC7nEp
         GfGAeZuWUSB8vdaFbuZ+7ATpR4eY83xclVteUfnofMFIJ+fNJJ/vmc5yoFaPIHyAvlYg
         pFpo5ic+/4YzHRKP2cGRHr/RJ43QsoyKgwpQsUl7zJzbgWjmGH8hzO1/E3cwgLMVKdpW
         zXb2LnCSme16O0Uc6hkd7e+QSSUdSl/q46dnk9D/dgQgEMRKa1CaL9oCrn0i6TIgwz1+
         u8iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797041622; x=1797646422;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EyR2BNG5YXmW8jNsFw+0zxj63ds8jHAnlJnt3w7WHl8=;
        b=vxz0USJq5ecyw1vbjblzK//y784K2dbD8MkBi/pub4eAaERblaIa9qVbTbcW2yjKWZ
         I4y0zU0VuOrt/CtHpbcTTbjJHfbgX1wefKI/tcHfKeTDcnw9zNUzPHbbFe3kdwEe2/xQ
         f0d6924UOw1Ufuiprp7UJAzD5JDqmUkjOaaFGst16DW9RTe7TOwPATxv3LQZVeOcKtBA
         dpEZMzWUiBeOtGC08H3UEg/iIlvhRdGZlSPN3RWANeUPKkBQE7pbAQF349sL8HB4BySV
         DRZnZpM5ATeXa04x1pdg6VNYhgK1s0ugm2EGVGzIIlCxy2lECR/bLW5ukNtXXQxOR3vp
         CcuA==
X-Forwarded-Encrypted: i=1; AL+hErHlMwKPM6/EqYzOMig5rvktlFS64DU+4CNqU7dWTdi5ypabRnzFWazVK8MtFibXwDJHPBHrIoGWiNY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHo+ST4FIEti1WosBqBAetpuLHuOWIdx61qqVh+9B/5/gTwadqf
	46On5jwCgOB982WTmkaSa46/ID5HdI2mnhGkscRgtsI7/3/xdDzaT+Id
X-Gm-Gg: AZFdTZdUOkQ6HzRTp+EM5Mbxha+RI2dFPr8p73JZpU0Xzl+FBv+D0UiOVO0Vqi7UfN5
	/5S7SyoCroW4KxsQyuBx0rce0DfFBin4cYz+YjLYhA8Jx9//wE793nMXuXIN8xWQLpWZpyXl1Cl
	5Ge9HYVpMVqXYY7rDlTiSccRaVY4VhKKXyD8EdlWx+cywwLF29vj/bUu/1TYsdyAdOtwxhsjXZG
	3l2Ljrxs8024HIDsYWS+CZi9sD56mxHtWYWmSs0sbWcRvdi3/qQogfrp9Fgz5xEJO1jHYVCH63a
	VZ84AITZYDuFAyuDd1gJniXQuLvc61juYHs39EUpG4AeP0yJDeuN7NbE1ni3f9EvQFFX/euy8EU
	+AK8AVmh6enS0itVLaA9clmAoblv4KhiQuloCAwENFMzaI2XYAWJga2OMzAOIWyWQunQy/Rq1V7
	sc9ixMunWV5Bf/bT7aPi7ay8ar1WPKkPlHmSs9RE2l2ZvIX7AXKBylyT9MYw/sMCU1gRgjixeYx
	gXiLVsajmyL+BPMChLQQJ83Nlzmx790bAz9Hu4rKJ8u3LswcSOd7LxFiJtH1kSThVUgVHck7lhW
	/nZZbOhSoFi5vBXsxWqyZTuh4pZevzPDzmfVSUEtXylotVbgbSOlxra7BgJEyZ88mO3Ce+YrSrc
	mLYAzSss/bAfEgMN9UkZfBuYHj2/rKrZIM7/tU9ujidM8p76AQwoxaRY=
X-Received: by 2002:a17:90b:2e47:b0:3b3:b621:4026 with SMTP id 98e67ed59e1d1-3b8ba01bebemr3143081a91.0.1797041621989;
        Fri, 11 Dec 2026 18:13:41 -0800 (PST)
Received: from localhost ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf504783sm5997678a91.13.2026.12.11.18.13.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 18:13:41 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 02:13:41 +0000
Message-Id: <DNIE37UTIXRU.2AZ8VFTA3M6F9@gmail.com>
Cc: "Alice Mikityanska" <alice.kernel@fastmail.im>, <bpf@vger.kernel.org>,
 "Tariq Toukan" <tariqt@nvidia.com>, "Gal Pressman" <gal@nvidia.com>,
 <dtatulea@nvidia.com>, <noren@nvidia.com>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <gregkh@linuxfoundation.org>, "Jakub
 Kicinski" <kuba@kernel.org>, <bhelgaas@google.com>, <robin.murphy@arm.com>,
 "Saeed Mahameed" <saeedm@nvidia.com>, <leonro@nvidia.com>, "Mark Bloch"
 <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 11/12] net: bpf_nic: mlx5: Add the queues
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrew Lunn" <andrew@lunn.ch>
In-Reply-To: <36dd9228-a594-4f16-b5a3-486e84bcedfb@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-12-alexei.starovoitov@gmail.com> <79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com> <DNFV7JXCPQX2.IE0R6Y7R9XJ8@gmail.com> <36dd9228-a594-4f16-b5a3-486e84bcedfb@lunn.ch>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 04:08 PM Andrew Lunn <andrew@lunn.ch> wrote:
>> things working. I recall few debates from the past where some
>> people argued strongly that it's impossible or very hard to do
>
> If it is hard to do, why do most new drivers actually do it correctly?

It's not hard to write. It's hard to test when code runs only when
an allocation fails.
I don't recall drivers adopting fail_malloc hooks.

> I don't see why a BPF NIC should be any different.

The recovery after ENOMEM is easy.
It's hard for the other failures. Like when the kernel cancels a bpf_nic op that
faults in the arena or spins for too long. The driver cannot unwind, and the state
of the card is unknown.
Such scenario doesn't exist in normal NIC, since fault there is a kernel crash,
but bpf_nic has to deal with it in a safer way,
so it resets the card and starts the driver again with old config.
There is no analogy to that in a traditional NIC.

