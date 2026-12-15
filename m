Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370145;
	b=oLYCT24XXvns0rzV/d4iLalMS05W0SQfWFeDcHV0UrwcrDRu0qUBZC1l2vkAMkv9T3AO
	 w7ELUDM8pVx+jBK3b/XLB46tcvlU5aWQW9Op9MeaZ20TMrsTQLzFsjmOZuW9ZB4i1kB+5
	 f595fbLjUfYz5nRYrJstCuG6oHBZ61gHYunG1pqEmGt9RRQuFQ8LI0J5IK4wOkFw1gj+h
	 dC0zaFisyTKLJEJRiBDeBzVxqfs6EMcUiQt5K6cI2EwW8dhRFs0JJ/IbYUm96FRekapLW
	 xIA7z5NPCOihkJF8BYGVu2KNU5VitinkDtWrxM35IqCuSCoTGSqVBOdEh6aNWfPL0BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:Cc:To:X-Mailer:References:In-Reply-To;
	bh=ZP/7VKMkqZ5L3BvFPM0uE/ZTbI1PmnVBzbpBGZldMw0=;
	b=Cbj9B3BshlxoZwCKx3aHkHqRnnb/msegT/8aViD2fsgYscJELtxBhFnPKtEMqNaDojiU
	 n3IL7Ujxfc051o2a6KSsJF6rbBlv+kGbacwMcnyEJeCWbLhEWx5O/jpRUN8nTWDCLYybI
	 XSIj5fs9nG8agJZR4RzHX/Ov/iAPPRx2lHNk17Tk2CvxC5T+enBjavwfSnWj8S6u1yg1o
	 m/b9Vv/CbG7PPf2a0sATmbwn09R0yXHznGDvDpkE8Rjxynjyjs2JevpAva+fW9yIF5EOl
	 IdiEJ2UGsWFwF+3+aouPRUX/vPwrkPsdDYaQESxkNuNBDt09Ogd/4IpouoUL756Agfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="JI4Lv1T/";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CA4606A321
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 21:29:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1CA4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JI4Lv1T/
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso584528a12.2
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 13:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797370144; x=1797974944; darn=vger.kernel.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZP/7VKMkqZ5L3BvFPM0uE/ZTbI1PmnVBzbpBGZldMw0=;
        b=JI4Lv1T/u+ojwHgeHsQAgSYSAJZ5SxR6XX8fXV1zeAown57AVWw62A6G2ZyqYXNAm3
         eh5ppf7+56u4Y1jMi/RP1kEt+QoVaFsBQ7HqoMex755sOBiwRSeHxDhvFazT2i9b4ACq
         RZDmVaCEO/KRzzdcqlOP4nwZwv9sPm8t04kYGWUAHQbGsTmTVI1QcZ7JSJoMJ0KTX26I
         6gYLWvWqcVsZuqM6gMBIU7kMc2rXAKtW7h2t71z9N4d3UB3X9za+5AZKyKsOxALO8Si9
         ty7GJ4QfuWBMQqInfCbSTh2piLqCOAOsWCoVjKXQ5vAuBlw7v6I9FKFA/1UyMgfH5qBF
         mmaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370144; x=1797974944;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZP/7VKMkqZ5L3BvFPM0uE/ZTbI1PmnVBzbpBGZldMw0=;
        b=LGaQV4xrVbOzxibBTyCgI2yCe0nuw0SOpMKSwkVHCXgHWE3+u8f/Wa11atbxqbYFnd
         Cu8n3TbpShn1VwkKPzrYTFQ4cTtUKcGD3M6UCzuvr/+sh55wkr2h7JnQs98tiuaYCGfD
         sC4gC0h7bAttk5Aa8JelJ1WGhn1AtlqYUerZeKc8/goJLvyt2O1HPjJlIq5irDxFhYKf
         wT0WXknXpvgga+KFzgRNOcmOy89rH6ehpUGtabbsqrzZOIZH9TtY0IxQtwJxvv61nuRj
         3sR1Nze8tM8QaoboJsaQMUxs6cJutirzTFu2zx4rU8JQYYhccf4ONZiKxkwwJIC9FI1E
         oEgw==
X-Forwarded-Encrypted: i=1; AL+hErHDBzKrIXfE88F4YmWxox7uvs9UrvbE596ExNRBJzhh0pKfNT72sm65EmBu0TO4qv0N2qiyuL63lxY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtaB/fYjP5NO6ktNNRvxfMj8DC8ENfvvM7qnwbjDfuPxIs3dzt
	W0wtWTm7lOeN02j4XcEt+IPqNm3T4DnWkuzxQ5pkZn3GHXl3/XivUrcwIRtNGlN11eN3ZunJP1T
	kIieIew==
X-Gm-Gg: AZFdTZd1MjwFk+9qW0WRwQfr8oZxYYz/Tno/eEkA4HbwtiMGWDlqK5v7mO6JRTpoTQj
	8B/RMOguzIx4MnAmBq6gHnhT0x9KBCP1gje8haI5rK8DuMaZkz4UEVoDHHuc1GVB4szijD5M2E1
	fEWN/A/1+Nejwm1E1iLX10F7ploN0cnMf17Cov+z5EwQzEcOpQdZaOd3jCw529za6X4xb8jLOQS
	wLXc7GmcJSspM5b0xq3I7xP7oR1Eml0WanOsoNOQC6LiRdJ0TZrSAe46SLU5d9Sz+Bx5OKyroE+
	tDZvG+VqozyD0Kw/nRWzykSbHM9oOkhyVwVThpzQHT7Bx/rGq6HUSZeNbQVzRxF23Qb9/nhUOxV
	3rbBW8g0jmfArXjz+k1UsLFS7F3q/cVkhAYwqriQue9rAx9vFFAyj3w9h/pcUc/qXnm7CbmAvnx
	H23p6WSJPBl4Clh4t14KobD/86NA5Avyyji0RhJRFDCLJsarxNlrMPsYBT4BzaU9IQKW3UWV1JX
	CQ/FwAp30U2p+EgHB40wKBpijJ0NJwakV/rT6uIEJaqLhRP4jr479C7qWSjseJAf/vrOqc/SsRo
	buBHXNfXEJZgoArwGCO0i/jcMIqlMqiryduE7DZWeR2uM4ars3/CetBy+tGZi9NS0EiV3JCjkWF
	wHqEoJvOEzw==
X-Received: by 2002:a05:6a21:3282:b0:3eb:818f:619a with SMTP id adf61e73a8af0-4285fb960e8mr117516637.33.1797370143557;
        Tue, 15 Dec 2026 13:29:03 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf6aa5csm333563a12.13.2026.12.15.13.29.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:29:02 -0800 (PST)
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
Date: Tue, 15 Dec 2026 13:29:01 -0800
Message-Id: <DNLMJG3N00Z0.1M65T61SSGZK@google.com>
Subject: Re: [PATCH v2 00/18] selftests/liveupdate: Add PCI Live Update
 selftests
From: "David Matlack" <dmatlack@google.com>
Cc: "Pasha Tatashin" <tatashin@kernel.org>, "Mike Rapoport"
 <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>,
 <liveupdate@lists.linux.dev>
To: <sashiko-reviews@lists.linux.dev>, "David Matlack"
 <dmatlack@google.com>, <linux-pci@vger.kernel.org>
X-Mailer: aerc 0.21.0
References: <20261214182938.3188494-1-dmatlack@google.com>
 <sashiko-outbox-269421@kernel.org>
In-Reply-To: <sashiko-outbox-269421@kernel.org>

On Mon Dec 14, 2026 at 12:19 PM PST, sashiko-bot wrote:
> Sashiko has finished reviewing this 18-patch series:
>
> - Patches 2, 5, 8, 9, 13-16, and 18: no issues found.
> - Patch 1 ("liveupdate: Export symbols needed by modules"): 2 potential
>   issues (2 Medium)
> - Patch 3 ("selftests/liveupdate: Build objects in $(OUTPUT)"): 1
>   potential issue (1 Low)
> - Patch 4 ("selftests/liveupdate: Support building the kexec tes..."): 2
>   potential issues (2 Low)
> - Patch 6 ("selftests/liveupdate: Support test definitions in vm..."): 4
>   potential issues (4 Low)
> - Patch 7 ("selftests/liveupdate: Support kernel modules in vmte..."): 2
>   potential issues (2 Low)
> - Patch 10 ("selftests/liveupdate: Add a test driver for PCI Live..."):
>   7 potential issues (6 Medium, 1 Low)
> - Patch 11 ("selftests/liveupdate: pci: Add a test with an endpoi..."):
>   1 potential issue (1 Low)
> - Patch 12 ("selftests/liveupdate: pci: Check PCI config writes w..."):
>   1 potential issue (1 Low)
> - Patch 17 ("selftests/liveupdate: pci: Test ARI Forwarding with..."): 1
>   potential issue (1 Low)
>
> Detailed reviews have been sent as separate replies to patches 1, 3, 4,
> 6, 7, 10-12, and 17.

Here is a summary of how v3 addresses these findings. I'll hold off on
sending for now to avoid spamming the lists.

Patch 1:
 - No changes. See my reply to patch 1.

Patch 3:
 - Added the suggested Fixes tag.

Patch 4:
 - Build init with its own rule, which creates its output directory,
   and include init.d in the dependency files.
 - No change for switching NOLIBC in the same OUTPUT without make
   clean. Like switching CC or ARCH, that needs a clean build, and
   vmtest.sh builds in its own OUTPUT, which it removes first.

Patch 6:
 - Fail rather than truncate test arguments that don't fit in init's
   buffer.
 - Avoid expanding empty arrays, which fails with set -u before bash
   4.4.
 - No change for TEST_ARGS being split on spaces. Test definitions
   only pass simple options.
 - No change for test_check() running on the left of ||. The only
   test_check() is a single command.

Patch 7:
 - Avoid expanding an empty TEST_MODULES array.

Patch 10:
 - Register the misc device last, after the PCI driver.
 - Check that the device is bound to the driver under the device lock
   when getting a device file, retrieving, and preserving.
 - Don't allow unbinding devices through sysfs (suppress_bind_attrs).
   The tests bind devices with driver_override and drivers_probe,
   which still works.
 - No change to KDIR. It defaults to the running kernel like the other
   selftests modules, and vmtest.sh passes the test kernel's build
   directory.
 - No change to ->can_finish(). The test binds the device before
   retrieving it, and LUO caching a failed retrieve is how LUO works
   for any file handler.
 - The session leak in luo_session_release() when finishing fails is
   in the LUO core, not this series. I've Cc'd the LUO maintainers.

Patch 11:
 - Treat a PCIe capability older than version 2, or a truncated one,
   as having no Device Control 2 register.

Patch 12:
 - Write the marker in little-endian byte order.

Patch 17:
 - Fail if -x is given more than once, names an unknown register, or
   there is no bridge above the control endpoint to check.
