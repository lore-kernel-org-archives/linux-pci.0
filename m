Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613237;
	b=Hg0Lj6MQjuzmWCYDjYzZY/uea1XdLmiGn5yA2GdvRfaq5JbgZJKZzxC4wp86XhQQ2yWa
	 VIbtRr2/+5EmpYaU9sWwWCewVtfjQ0+e9+ekC5wz7UV4NcLNYFVBF/UYUaWl5tj+P9h6L
	 K1oB7bw6I5zFyJum2Pzy/XefOXdc4oPkoIp0q1gzZdNOEXfPeo2HwCl+X1IhGpmeXqYIX
	 n2912fikCMc9hXSvHOO7B7N6YlPcw5/VZpQ8vqg3MT9R4+KWYwHRlVmmsF3xXNB2y/132
	 lh7+/dCED4ABeoIaGhmTqsu2G5VF5h0mzNnc9l/sEHoTHp1Pa1VWOMLGl8Eoh/eMHMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=MJf1VoIysOUHZ1HTgy3UMPwag3WpDQO0Z6miExgtpcs=;
	b=jw0KBpY4kWgdS4wQBJfzS4msyiVwFLSn3amnN1hKetsDi8MgUAsJmfrky9LKIEspRSag
	 rDleSlWO5PebNwbRJHaFzoIEr+oPT0krXbPRt29oQl3Q+61JJMwFlNBs6+PYwc5wBHouw
	 DtRDKUpUMyCYGvO1tGIhuM9qmGbogtW683LucHRa2b9CO7E4MbPhCDozEbzuQQsbIvinP
	 0JYPgClIYtW8GwHFj3AEq9Xozf+hxmNkRj5E+hys+b12hEcUcnHBe7/nKN/6f76SgY7X3
	 OovzBQlkdV/WeQTFFTqc4WpEIGOxiDgShLFnUxqY8GCTGL2GhzBR+BwCMwm/p+2SFGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nd0OKdrE;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60FA606A680
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 17:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A60FA606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nd0OKdrE
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce131c6d29dso2434665a12.1
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 09:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797613236; x=1798218036; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MJf1VoIysOUHZ1HTgy3UMPwag3WpDQO0Z6miExgtpcs=;
        b=Nd0OKdrEuFbfwi/ZebLx8IPuimxlVTD7sRtWOMszcGqyDmfEwkpokgSb8IRnRNuytb
         pIjFUkkZIVmGkbPYHMZHAI11GHydHiZSAv3rOw3PVGplqQ8ok3YY1aLBGOKt37/Op4A3
         sa3aLKgycIUz1j12+ra6fS+WQIfOss8BhPUwfGNS9HwKRkPebfvuStHMlLFLbp2/Rt1z
         +wAvIYt8oRWDSmhKb8/TXSmZLzcBPpnM4S2Uv6c2NgDOkZhLIU1ivprFfuRnpWfdwsn1
         2uo54iM72vqpLvlry4An2vdKOmZdkwAE6tysQRxDd46U3bEfLaKxuCx+AojlpPPSnW1t
         Vyrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613236; x=1798218036;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MJf1VoIysOUHZ1HTgy3UMPwag3WpDQO0Z6miExgtpcs=;
        b=sg5xf16VX6yYYEdIUPIg3CSfYncQD6gGFbxRXwxCdyogL/BvF3/ivNZ2MAhLlmEy4X
         j4dGSWD36+R17fdf2nSnL6dvt+i8v8pUQR/BTvRdRpqs+jE/OtJch/XIn50HCV2G3Bit
         sYfwbzAWb3vYDHfbANNWrwRYisiM/7VziGfF7tdt7jkXXa8w57OduFfX31aQ5BbmV6Qh
         SLDipim5ITMWK6zB0XTqC3FW9nWj8x7HWnVQEDvCM2GLgaoSlNI+YO8ooEjqSH8/VUgs
         Vwoi3cfb1XLsmACDbS0NhxTmjzEjXotapF92h4Q67MwFI2U0pdFpis1qyFMFz/PEhk5u
         xHxQ==
X-Forwarded-Encrypted: i=1; AL+hErGKJiBoTje2bezifCkw7DmJzcIDx//y3gWuItah2mZbLpiHqoBgz5J37RS9Lk6s8UBTGGFJV6wsWZg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGR2aXveA/afJk8yMlY2o5ziVHq6jrgPghZmmHlgtTqL+zwSGjo
	DfDf2nqkbV5hzK7r7uHi/fFNsYRP5UTRYYKdNcXt4c7df87tMA1hmObLq6GGiJmqbYV8o51L1Ja
	TOAYXs4fwNhUq3gPu9YBqJfy611R3r1zvDw==
X-Received: from pgbbw23.prod.google.com ([2002:a05:6a02:497:b0:ce1:687f:8165])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:e113:b0:3e1:9220:9d10 with SMTP id adf61e73a8af0-42b453d84d6mr2847516637.35.1797613235850;
 Fri, 18 Dec 2026 09:00:35 -0800 (PST)
Date: Fri, 18 Dec 2026 17:00:35 +0000
In-Reply-To: <20261218134501.3198-3-sieberf@amazon.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218134501.3198-1-sieberf@amazon.com> <20261218134501.3198-3-sieberf@amazon.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218170035.1261019-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 2/2] PCI: pciehp: Remove devices below a slot whose
 power control reads off
From: Priyank Rathod <rathodpriyank@google.com>
To: Fernand Sieber <sieberf@amazon.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
	nh-open-source@amazon.com, Hendrik Borghorst <hborghor@amazon.de>
Content-Type: text/plain; charset="UTF-8"

Hey Fernand,

On Fri, 18 Dec 2026 15:45:01 +0200, Fernand Sieber wrote:
> Skip the early return while devices are enumerated below the slot, and
> remove them as for a slot that reads powered on.  The same applies to a
> port that no longer responds, whose Slot Control reads all ones, which
> decodes as power off.

Sashiko's deadlock report on this patch looks real to me. During nested
removal (`pci_stop_and_remove_bus_device(D)`), `pci_stop_bus_device()`
stops child `E` while leaving it on `D->subordinate->devices`, and then
calls `pciehp_remove(D)` -> `free_irq()` under
`pci_rescan_remove_lock`. If `D` reads 0xffff before
`pci_dev_set_disconnected(D)` is set (e.g., during safe removal of the
upstream bridge, sysfs remove of `D`, or before `pci_walk_bus()` runs),
`pciehp_get_power_status()` decodes 0xffff as `PWR_OFF`,
`list_empty(&parent->devices)` is still false, and `pciehp_ist` enters
`remove_board()` -> `pci_lock_rescan_remove()` and deadlocks with
`free_irq()`.

More generally, `pciehp_get_power_status()` doesn't check
`pcie_capability_read_word()`'s return value or
`PCI_POSSIBLE_ERROR(slot_ctrl)` (unlike `pciehp_card_present()` and
`pciehp_check_link_active()`), so 0xffff decodes as power off while a
disconnected port (`*val = 0`) decodes as power on. Letting a 0xffff
port enter `remove_board()` also skips `pci_dev_set_disconnected()` on
`SAFE_REMOVAL` (issuing `PCI_COMMAND` accesses below a dead port) and
still hits `msleep(1000)` after `pcie_do_write_cmd()` bails out. Bailing
out with -ENODEV when the port doesn't respond avoids treating 0xffff as
`PWR_OFF`.

Also, checking `list_empty(&parent->devices)` under `pci_bus_sem` without
`pci_rescan_remove_lock` leaves a small TOCTOU window if the last child
is removed or rescanned concurrently before `pciehp_unconfigure_device()`
takes `pci_lock_rescan_remove()`.

Thanks,
Priyank
