Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797169517;
	b=VZx5/0YPBdJpFPCitpxnEZe1zH9bImZPfnG2wCWVgj0AmKR0H6q7jFhac79JRf5tCe7r
	 zKzQRo7kTJGFg9OEpso86okl1LaTqmujNOO5lC2lyfNBLOGNa2m896vHQ6QRZ+DSfhbbU
	 vJ5FvJKrJbbHQHvZM/iAniuI71Hqa9KHEj4jMwFQNREPUz+Ow8sBAp6jqKVh1vQyfARto
	 ycPH0j4D4WiLuWKe23vr+0raBoPttlYFW6hcgH8iWzqcZcvga8YNcWvJWIbLkAAypO+7a
	 y9AloJkoYyFPSSCg4FsqofSMA2Ny3i41UpIx/vMbg/vf9MLXXPUJkElBYt81GOcPizw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3RGsy8l7CRGJPm0zXSDp1cDdhJMNRyuyNCXrCQwti1o=;
	b=pqNL8GCgEKKgGchZwRO6nJwI+7Rzoca641hyq2BSKehlhpZ7JO2mSylV4mUqKuqY2Y1Z
	 5E3tRbVU5YJeU3xpMjAp8XW+/lzBfF5k6lyebRBRVhHghhWujPFTdApEMdusUr6/C1MDI
	 63WTnp+QoJ0OMoYWRuadk63XUnxzB8gwvH/TH7Zj3DED0hF2GAuyByGpWx2o7ksL0FIDV
	 P8Y+ETWquq5gue9Zlt0Vn66QQ/HDkXi9jn7eura+vz9tDVQXG0JDStLx8NiB+ZcnVFoow
	 iLjIqrKSle1cNhGbhIczZOJqMbJHWABYDTAPjO3/POoO+RySG2WnTALXRQjUjCEVMNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zrmWXjSV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0049606A327
	for <linux-pci@vger.kernel.org>; Sun, 13 Dec 2026 13:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0049606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zrmWXjSV
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c516a574bffso402867266b.3
        for <linux-pci@vger.kernel.org>; Sun, 13 Dec 2026 05:45:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797169515; cv=none;
        d=google.com; s=arc-20260327;
        b=LUmTKBUC5/YNwctgKHmRsdOy0O8BrDGFu9YirwsZE+xDCnrmRmZmKWIpwcE/pMyiAr
         rIIQVamOuBEQr0iW07E1N5BgRK54SYCYGzx2dQdOraUajI7F7FYgBrCcsjrypHKq/jZV
         cAfPWJEa7EovS6wjln+klj2RlrNcphyMfMXh/X/UtIge0lNQdgSEgiBeJL/4y9Lx43g+
         P0cg84uW0/MHL8APJWG8DCC26h3H8cVWjh7qjwRYNnuJNiN/cjXr7jfCL+cWauxtH1Gr
         RO9jcxj7WUyUbbiNgo4WtTA3+4F5TcW2JEy55u34RvWMDQmpMCPGoKzWdAYWlTQlDSUV
         KmTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=3RGsy8l7CRGJPm0zXSDp1cDdhJMNRyuyNCXrCQwti1o=;
        fh=P2KIdR7r8DkxczhR5xE+9pgXJ/lEDeGgAnLA/GS21Rw=;
        b=pqMKBpwuqvKTPtXdTjgv0hnfKyK0t7xGPjEZ7olZlj7XaXLzTJgxRVxgHyu1AoFHXF
         /esevocfnmMNnaa6i2CaoB/nqE1K7tbO8h30imM3XYhjJojUXTDUoeWqDQNrVZA/Og24
         eZGzt0XxNa1VEdUWNBH3Qi+zyG4lqOvPg+Nrdsgc32RQ5au2PFtumX7Xbo7lrdP2KNjc
         Fd3LkWdBoK9D0eUlp6M5K16yJjgcgmJmNPaFhLNJMSjbpulHilCvUoAI3mrJzLwLoV0w
         NRN7jMMcxfA45fE1KNly9KqBfU1QWgry/qx8PWqv5WW6LSsKzvIj5GSsZG6662f92ks1
         L2wA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797169515; x=1797774315; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3RGsy8l7CRGJPm0zXSDp1cDdhJMNRyuyNCXrCQwti1o=;
        b=zrmWXjSVo6oLmSdvNwl2Co45JkYJCx3iuF1z/l3Xn1a7a1/2fJttc9eYs+afnmUPOf
         xu//uKZnpG0Z1gBKQyIbARslEzpJSJEg2tsOIG+Zf5qWGPVf5y5XUNnWbJI0sQY/Map6
         TmC/7ZFyI6PyyjheQQ+UCOhkfAO/peg2zzrydzXoyDIVdNGQPO250EfKDqhunCb6Uz3E
         u43ntf9+0NzGhttFliEeGM1jpkFFjOOCWvaTRW2E7N6N7O5B9oB/xu0tPdSJaqAEkUYK
         5K7STK71/IeyhlwpDWN8oeCCXK4npRPy3I0GqgTFLwos7qK/3I+qO9QgX47bPh9Jhi77
         sOlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797169515; x=1797774315;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3RGsy8l7CRGJPm0zXSDp1cDdhJMNRyuyNCXrCQwti1o=;
        b=tzI3J3nXewsv9ydFIAIOuHIkaExkQp8z9hdw/rcqrbQO1qcDriR9EKSo1SdflEU31T
         QJidF7o+x1v0QSqKv31uNJXDtV1YlUuOwf1TllmBt3wJOgXI8mqw2tijevzrdSw4CFZD
         XUNPEkrXXKDArnOtrYKXLWD2xq52oIPkvuH9NiMKet/oul24d6ga7ECIQKrSZTE+Pn98
         skUdh2QKUoC/g+e5G5dmkqat/cJY25LZq9UdgRBMLx73nJ0myaOLKok0uxvRq4QmNPpP
         jB2Apjwuz+eKx2jp6+KmhExd/CQJYXXLwYyT+mj1+Zf3TytQz7P0qJiljsnsAkBeKVAo
         I4DA==
X-Forwarded-Encrypted: i=1; AL+hErHaK+2R7kIUJAzG+jR9OESpGMo3qxWCJdJL5odZ+/hCZA+M1Q0MXQzFmM2PfSjlt2ux9TdyOPvgSNU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgxyQVSkboVBPVizxQE+SiQ/4F+FF+xBGNk1/S2v5NiDNZ57Bw
	OuMtiBZsJ6xRuPg3f4/2VuodFBsar6GVjVGCLlhWTWjoJHg4sYsJqGz7NBAP+Z9Ub14/1COwlKl
	YkenwbPtCAy96uMgTabO1F4VHdUd28ZgfaNML
X-Gm-Gg: AZFdTZeMKBQvaqvCqXvsCKHcWwBj62DUeDqWM+7Qa48XMEdNQ89jDZwsSC8518E4vWb
	EwYhoT2UAhW0yPryG3pMLEn0z031v9Fth0+eTCvWe+bcQ3YAhxqd8Rnh9F54zzMcg/jFurDK4nX
	NYJ6sPoHWrcmDNqp+nO8iHmwzTaCQYxmMhnFhdJNWRWVKiKDYwuu+L7KBd0D8armoJ2wG2O2XO0
	oUTy7UfoHFB0gAey8zobDGoMr+t3qjAhCzuj4Ab1yBb1XtkLHMxrxs5AEwVB6eVCfRLLgkUaQUd
	aGROJaTxanOMOnP/eKLnmWXXcEvnoZ3m1+LAL4zvMsAdETANTEbS7/fZrF+lO9mfu6tgUma4qyw
	DlK3ZrQsFJ+kgQvtKkh5TBEXtb8OP48ss
X-Received: by 2002:a17:907:2d22:b0:c55:4d56:2283 with SMTP id
 a640c23a62f3a-c55f39b310cmr218888166b.28.1797169515036; Sun, 13 Dec 2026
 05:45:15 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 13 Dec 2026 05:45:14 -0800
From: lxldev.contact@gmail.com
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 05:45:14 -0800
X-Gm-Features: Aa3M54pRn7f7h5Pj8Y7NPd-pDU7qssU8c4zbA-iFqutK3iWg64PEiU7wnFb_Dis
Message-ID: <CAN0v7AqSyUwVsOdmUEEMNqPQLOaGwX6B5WvADo_tKeu3223tbw@mail.gmail.com>
Subject: [BUG] PCI: vmd: Panther Lake 8086:b07f managed function fails probe
 with -ENOMEM
To: nirmal.patel@linux.intel.com
Cc: jonathan.derrick@linux.dev, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I am reporting a reproducible VMD probe failure on an ASUS Zenbook S14
with an Intel Panther Lake processor.

System information

- Laptop: ASUS Zenbook S14 UX5406AA
- CPU: Intel Core Ultra 9 386H
- Distribution: Arch Linux
- Kernel: 7.3.8-arch1-1
- BIOS: UX5406AA.310

Problem

The following error occurs during every observed boot:

vmd 0000:00:1c.0: probe with driver vmd failed with error -12

The system boots successfully, and the NVMe SSD operates through the
functional VMD controller.

PCI devices

0000:00:1c.0 System peripheral [0880]:
  Intel Corporation Device [8086:b07f]
  Subsystem: ASUSTeK [1043:1464]
  Kernel modules: vmd

0000:00:0e.0 RAID bus controller [0104]:
  Intel Corporation Device [8086:b06f]
  Region 0: 32M
  Region 2: 16M
  Region 4: 16M
  Kernel driver in use: vmd

All resource entries in /sys/bus/pci/devices/0000:00:1c.0/resource are zero.

Relevant kernel messages

vmd 0000:00:0e.0: PCI host bridge to bus 10000:e0
vmd 0000:00:0e.0: Bound to PCI domain 10000
vmd 0000:00:1c.0: probe with driver vmd failed with error -12

Possible cause

Both B06F and B07F are matched by the VMD driver's PCI device ID table
with VMD_FEATS_CLIENT.

However, Intel's Windows RST driver INF (version 21.1.0.1006)
distinguishes these devices:

B07F: VMD_dummy_function_inst
B06F: VMD_inst

Reference:
https://github.com/arakium/IRST-VMD-Drivers/blob/main/IRST-Ultra-Series-3/iaStorVD21.inf

The absence of PCI BAR resources on B07F appears consistent with a
dummy or managed function. The configuration BAR size check in
vmd_probe() likely explains the -ENOMEM return value.

Could you confirm whether B07F is intended to be handled as a dummy
function, and whether the Linux VMD driver should avoid probing it as
a functional VMD controller under these conditions?

Expected behavior

The functional B06F controller should continue operating normally
without an erroneous probe failure for the B07F managed function.

I have not yet tested an unmodified upstream mainline kernel.
Additional diagnostic information can be provided if required.

Best regards,
Eser Kubali
