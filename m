Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027593;
	b=5ByWJq4o8Go7M24FQ8zFAYL5ByIqSw6kDdf6osfF/rwXOGhmSS1quRlsskXaldHwaWsJ
	 HpP8M9xp3jAmJubrjZ1TCJv5po5E0xSfalIHQmYJZfwu8YKcmY8QzLnkvdKtf0obBBklw
	 sYol4KOYRtHV5vw6tSC/KAtuhqpxzzCJ41KWJesMMSsENcWE2VoLFcWzY3H1RB1aQFKrc
	 t8CjYU8++TTz5yEErvRX93OeFY+mHBI/j95fR9mJEmNs7gPsUCc/140gmCKU0qMMoVZDi
	 1JUTGcRNoffvcjkv/vLon5JUYU9NiUOElsEa2AhEifmOFxLxlWY3UM/xnlsDL158xnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ImBPkR1KCk1PF37673a3dZF9VGCc9fTuORqObuF6JOY=;
	b=LQSWIFPxTEBZ7HqDo5t6ZZPwOOX84UW/9EwaPLYfQTSilZlyt+JdTmxBZq2X2qd8uGFZ
	 yuHZr/qk4SjzEiqwOvPoPPuG9p/TqVIpZGwvavaDN+p6aa11NgCkxNOfpSFrBexSo8XEc
	 KWAqQXT3wvbB9TkP6yr9Ys/l3C0i/nHXJqNz78lyHU/h+AF50ZnMUH4yI7x9AIJ/acV9I
	 fD5zo781JMU8PKAc//vusJo0IFGXAnsFMaO+KnyDc+dXKID7FFCaoGaEIVvLy1rgT5Mzk
	 owEHKxpoLoyIk4sAmKbiRQmNsqVwFxP3xW8dJw5Phzv5D3cJuMcoJVf/gmTqjAe8xgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j9j+bgd3;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FBBF606A31A
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 22:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FBBF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j9j+bgd3
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e052d513b9so1049473b3a.2
        for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 14:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797027593; x=1797632393; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ImBPkR1KCk1PF37673a3dZF9VGCc9fTuORqObuF6JOY=;
        b=j9j+bgd3QO13jFh0l7fOf0d22Wu7a0nLydy8AuEIsRVAQVUHhbMt79H314iS0s7Kwf
         pmXxpuWFXMkK0UNbcI93gu2tU6Vj7pzma1UGiZBw1r250LTw9z7XY4Vg29ze7TBrwcTc
         UBWXNVZsJaHrqcsvYR8kR0j3eQ3AFDy252kuJaN/sqzD819J7t9nVwntpzOKCY8LWHtW
         ygKoLG4rwLycEStTa1ZpX6yG0x4wKrUeKZsBASQIAvxJb6ami4TRMtn0SBBNQC9rwrJb
         TuiiSmmqsY3QFAaZFqDFiVQ7Gj3+TaSbrZVJICmMz1rlPFXC6LSW3P38HNhml0bK2RyK
         zLFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027593; x=1797632393;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ImBPkR1KCk1PF37673a3dZF9VGCc9fTuORqObuF6JOY=;
        b=nYKmTy6XuZsU+t623iOaHerwiA1yqEZKKBCFjoIWda8JXKGOlqz0wIwp9euUvKAJ7o
         bimTPy/p7U1hxXwVq2rOTZe4W4ECFtl1ZY5ZgOm//QZNatoJyHXFOLiA+8xmqHMzyYRV
         L8U+fQ+qPrzHFCXsLwT8G1p69/ZoCG+1KFgurnyg9wx3KdiX/7TzQhnACauWfO7EjZW6
         Jl67O1FSLXAJ1uRDmoBsm6BOgIHZ2J5bXbIlRyVDmWaFAPRKjEzE6kLnlpwlzHTJ4Ml9
         CrYF8EGwbBLky8ww6ywvaGvl4JJRpzOQqxTVcNEgMYix+KHmPwa8+Rtuvc3Lnq3vp2fK
         YCjQ==
X-Forwarded-Encrypted: i=1; AL+hErFVKGwR27Mfzxp71bjukZK+2PJR1eJEFdJoBqB4PUW8gVuf/1k5P6G8jMAN7Esdc+Yjx6VNe9PgBFY=@vger.kernel.org
X-Gm-Message-State: AB4q+uET1h/g4qzH9JNxWqxo5z8uAR3Rzo0OFItcAKsjzTLGFlSSsSzi
	6BvOdDbIX45UXAok8py6q8eRcq09o7w9Wsnj4sHTB83W3pgI+BrLAZwrrfvUOE7mwUn5ZpdzRH3
	9wCPHoxJ0K5evCebxEN9BaDmUYQ6g2avURA==
X-Received: from pfbhh12.prod.google.com ([2002:a05:6a00:868c:b0:8e0:d2ac:6ed6])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:4307:b0:8e1:8f12:314f with SMTP id d2e1a72fcca58-8e7c69f5c43mr3943155b3a.19.1797027592518;
 Fri, 11 Dec 2026 14:19:52 -0800 (PST)
Date: Fri, 11 Dec 2026 22:19:51 +0000
In-Reply-To: <20261209064657.2127-1-lirongqing@baidu.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209064657.2127-1-lirongqing@baidu.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211221951.435834-1-rathodpriyank@google.com>
Subject: Re: [PATCH v4] PCI/ACPI: Initialize the handle in acpi_get_rc_resources()
From: Priyank Rathod <rathodpriyank@google.com>
To: Li RongQing <lirongqing@baidu.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, linux-acpi@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Wed, 9 Dec 2026 14:46:57 +0800, Li RongQing wrote:
> Initialize handle to NULL so a missing match is rejected by
> acpi_get_data_full() and cleanly turns into -ENODEV.
>
> Found by inspection; a zero handle is rejected by acpi_get_data_full(),
> so builds with CONFIG_INIT_STACK_ALL_ZERO never hit this.  With the
> default CONFIG_INIT_STACK_NONE the slot keeps its old value, and with
> CONFIG_INIT_STACK_ALL_PATTERN the oops is deterministic on affected
> machines.
>
> Fixes: 169de969c018 ("PCI/ACPI: Provide acpi_get_rc_resources() for ARM64 platform")

Hi RongQing,

Nice catch.  I walked through acpi_ns_walk_namespace() and
acpi_get_data_full() to double-check both sides: acpi_get_devices()
leaves *return_value untouched when no matching _HID/_UID is found, and
acpi_fetch_acpi_dev(NULL) returns NULL right away on AE_BAD_PARAMETER
before acpi_ns_validate_handle(), so all callers cleanly see -ENODEV
without any reference imbalance.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Best regards,
Priyank
