Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626958;
	b=pYtH3wYJE6XR0ndMba024MmCLM0BsINxxGEb8ZvsPccFvOLJykvaPW4vNXCyZIePJBzk
	 BPU1ItLquEAgTwerCqEzCt/gtvseJmECMvcSD/NuGXlBs1d6MCDbrPvoOkYN5Anwwva5j
	 EC0kWwG8pqHcFeFMYnxDCZoYLwJKKt8ZOi2b0uT5Abmzn3I1/XItevUQmB4SwBONZ0nIG
	 tFFXBEfvnR2+5VGKHT5XDqEzFRKb/2OvZABa4Y6KDzoYwqkTO1gu7/GPyyvL6mltAHnCb
	 wZQSEQ/WPod21AJ/9j5Pn/grkYbqSgTYhtDtp+4CTiYzcdjjAxqqUpup8RyrHOEaqRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=203lBMJ/iB0yHsrJs2i8jmNfomyx6Ym1765q53WxIps=;
	b=WoURyfq8BwLsMSFFPE7qoo2L+GfyxmLVdoDoFvlHoNi/vR/cDlDbp+UEd2j75Z3R9xGh
	 ZEmryirv8/Sp2MbkLTASFPsIe8RoN5vsbeDTF/D1IfWiL59NruewTXE/L8u9ppsFBDeoT
	 EiCbPUXxvLBXkB3pBUPnUvxz9DorxUK+Qmkm3cty2qD+P5pkLVSICYu2XZ4caymmMYQvr
	 Iw0MHjYVeQITesiOITws8taBBuHCs2G2wF8TDro2/K17HZ8EziptGieQo9YZMBU5gJA0c
	 dozEbOdnd61ijkDbg4rTVsUliOEOtod1DdwTtVOOVKphPBFeE0uSh6LH3LnhVTn1Ikg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PCpthkEG;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EADC7606A32D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 20:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EADC7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PCpthkEG
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so2264516a91.1
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 12:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797626957; x=1798231757; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=203lBMJ/iB0yHsrJs2i8jmNfomyx6Ym1765q53WxIps=;
        b=PCpthkEGzaVr5yDlNsekwmdhl20udKk5hh4i6NjluhGS4tYlwjJbGdi5i4qD1xROOi
         nvL1vLF9pMDqsIEVhLthziZGgv3zBA09DhArRS9yfyr9rwRFCpkLXNm/lJskWud4cuPI
         A6ZIu69qzju/ZLSBBj/WuIAglnHiHeVgdBNPdq+MHItsa3ZFcQo3xwCSzFR7mO0rMsqi
         s05+yp3H/xpZL6GchU/wUmKCTxf1zCLN0mVdsMYxyrm0mI86XRnlqXhGb5J+Lp7SivQB
         FeP7eINwgE2lRQDC3KOaDJgwPg0yVdxc8QA9F+qntMPzvwQIIpzzbQqxEf8yCIRLXINs
         tXLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626957; x=1798231757;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=203lBMJ/iB0yHsrJs2i8jmNfomyx6Ym1765q53WxIps=;
        b=uso6zsOLUmKPP2x69gZ74W9PWQKVAi/ucKssFgtEvKb3pbD2uAY3azxw07knZFh1di
         Mh0T9NKCpi0FoZ5HbxfbDU+2NittK3sAopDZoD4Dtw1hSr0cdt2pNtsLups7CmqIOsK6
         nwBRuDimYmVuDzE8ipKw/YHy9DYRfu/LbbrPSWg4dSN2PG8VGO0oIpXXTNAbYVEjNELt
         /9iwg9d8vg4vAqTAWFtaYkf7LbLyHfikAbOrthQY4Ptd5q9O0y5cV3df5hxHIe8jVknN
         p0/lW6MtdLt5w3TIQj/ldL8IAK8EOMHXrlAz+dkfT8Lz/gggXasR2JuogvBGX/qkRNv9
         VEkw==
X-Gm-Message-State: AB4q+uEDq+j7MNcNJT61Q1W52KR6q5OfrTPYlkP0qQ1/WcInTeycrPYc
	Ztybklt87B+oOyZzaEuYjVR7hj3EieWuxaSZPxy/ftcrf+HiD6aqzylN/0hZlYorGkTbNKun+v8
	bhyiH4CkxwQqpMmF88IGrwZpYdRBrU4uUkg==
X-Received: from pfcj16.prod.google.com ([2002:a05:6a00:1750:b0:8e2:a8d8:a148])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:5388:b0:3b4:1926:9eb5 with SMTP id 98e67ed59e1d1-3b98f6794edmr2739824a91.10.1797626957164;
 Fri, 18 Dec 2026 12:49:17 -0800 (PST)
Date: Fri, 18 Dec 2026 20:49:16 +0000
In-Reply-To: <sashiko-outbox-276681@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218035230.3496134-1-rathodpriyank@google.com>
 <20261218035230.3496134-2-rathodpriyank@google.com> <sashiko-outbox-276681@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218204916.2829431-1-rathodpriyank@google.com>
Subject: Re: [PATCH 1/2] PCI/AER: Expose AER configuration registers through sysfs
From: Priyank Rathod <rathodpriyank@google.com>
To: sashiko-bot@kernel.org
Cc: linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Good catch, thanks. I just sent v2 fixing this by adding
aer_pm_runtime_get_active() (falling back to RPM_TRANSPARENT +
pm_runtime_barrier() / pm_runtime_resume() while still rejecting
RPM_SUSPENDED and PCI_D3cold with -EACCES) and extending the KUnit tests
for the pre-enable enumeration window:

https://lore.kernel.org/linux-pci/20261218204840.2828292-1-rathodpriyank@google.com/
