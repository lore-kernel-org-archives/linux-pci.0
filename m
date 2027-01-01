Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762217;
	b=RwpOSFNOVT2acOdTR7BlL8c/OL2/k9AxP4B/IvbN1L9WtyxjKF0qUxnSmHei8jzFG/4f
	 LcGTIrXDobWFiXoqux+TN9KXvABFcZIbcQJIZZo83dfuIoZuMmSFIGSbstesQSQnodZO2
	 +l09Mn22g/3nxeuwa00srTcTSBcKsafW1AqA7+hUQfzNKAyfENbkNantpUd/ygHGdB20n
	 jaQXULRilndO0aX+mgaiV1+HyRSWV5IYOYIetnqhke/nkwDkmy4p+705bvrdck2Lb/kqT
	 QeN+lcM+Xk2IdF8CG9RFyVnmrn0Lh8Gh8b9g++S9BwOu9BaIT4Ec7EIpMul5d5j1O4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fKyVtIRxmFns5tIQ3AyrBmjz5JZgdDL8ZmlkG+TJySg=;
	b=i9Rp7UQAgIa0B6D4QwrQytKr69qNgIWFZ/KuX9FO1uIhOMbGhaTiFwmN2cgB9ZwIYyRX
	 wQL+6xoLeQO71PYcVVQ+O/hMiYG1Dpd/oLFB1uiitq7Dlye3lJK1WACDhyfvzBm/eATwK
	 4KJ3m6ky7xBKaD16SfxWHJdgwm+tyf1haj5GesUna0u6SrnoU7pRf7oM8wcR8a2VBMyNH
	 rxraJcRm2C9NfCPuno+AQAHUrppysurCYEtGMqlFHRVgCnX5lVrkoTwlqEOw8LcBHiBtN
	 1GSHiLWSyXaxHD0Npk/DwbqXWgZgQm464Fam1gKrrjBHL+81RE9KR0ZYTqMJrSkvo1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M5M+QzGY;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1482606A697
	for <linux-pci@vger.kernel.org>; Fri,  1 Jan 2027 00:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1482606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M5M+QzGY
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ffcf1681so11312432c88.1
        for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 16:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762215; x=1799367015; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fKyVtIRxmFns5tIQ3AyrBmjz5JZgdDL8ZmlkG+TJySg=;
        b=M5M+QzGYPc5SLVpY/vcX/vztRzDNPed8mOHlNVH7A8Z0/9QfqvQJX8V7HsPD6frYJO
         9dyyStM1i3COqurKCs9qry/jPxmqZFAAcpsbRn2C4ENqN5H0PiQCrYiL/1ED2J69juNN
         CDIpW+w6XhZomL33x//kwW9ECJAiu1CCjX400/+ngrz0hLQPKOE5tM+NNGGKuM+9DhVn
         vpwGZscyhwdcQmTxAUOKTS5wAjKoFUWvMWt6o3/E/1xRaXzFISSIq5KEZ9dAS8n009KX
         lByRLKwF6OOqlq9PbElpQ/r9D/XJL79CebK0DhxB6fE2VtT0lzcb2/cqfm2a7i5cEGlj
         tXsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762215; x=1799367015;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fKyVtIRxmFns5tIQ3AyrBmjz5JZgdDL8ZmlkG+TJySg=;
        b=ocP+9hhpJsgcHzsF/PCkKeaIpLJqO6lVlvm0ziPasA9Cj66iytFO8yQ3C5YyXMKtsT
         PaUft2Y/E4AwM9iIOu8XgP/Oe6vxwP1+tP6Zi3tpRAiirYB8omi+dVIYMHacvY+5TNfH
         lN+VNOpDGH/I1M5tTzwkb5iUIueyBz+2mTD0v9NlCGZ/To9000TihoNjd2OicAOVRjC8
         0swWZDVXHiinOCogIcYMsLMo1BZ7ZWT7cNuzvo1AypT3YD5iZ1RDS0c56Ok4Eev3jvNn
         WLAJNekYFnXzOsMg1eUIqdWvwHH01xMWaeu7A2fofNL9kzNCSx6fHXhWau+twRdaM1ay
         q+RQ==
X-Gm-Message-State: AB4q+uEfWADqbZu/T15ebi8NUZ5ly3MQP0NUvhEQmwdlpfskdJlfNZQr
	qqf4PvY7YRL0bHYP2FviFk8mlKihL56UYRodhJTja0XkmIykDwr3ZaMjTaPptg==
X-Gm-Gg: AZFdTZdGwgDQsLuseJYohz6wRK6Kujw9norCMMe6VWJ/ZQgjOuTHNrcn58nGlj8LWiK
	Dk/dTUHYEQcz0rITQu4bo6fvInPj6atLKqDVYVysKp3q4jbD2p+cuEpmtb5/ueeJvW+bPeMrMJA
	pILTA7rEi+HwyFUY/F487efrZeq9nV8ig46vy0m6vjL6IiImnkELoMhVXEHT+340UKpvLip3xwG
	AUXxdldxdeOffTt7r0KASpwzXofrmzpEKFoYo9pZ7USvWG5Q9n9J7/ub/UDMnpVC/b+VvpWIUkd
	WJuZR2CyoFiAyWtCN10rGJ/nZB1yYC6majLN1x42jJA7htIukmB6cLitaFKbKGUSuP+VN3Gt0il
	kzw1QGG3m+LnnhI971xwmq6q7hgGEVtdgWbZSL9PSNQPbN5NBYVArbHJvNzxxfChXerXV7ATWbV
	zS3x8UoQW+foA87yzml79lN9GUdqjtVjTTsIWtum44gZrHeeQQ76X6a+QoTW+I5LBnTNGcGyhLF
	0nJ/SovL7MnYCTDFo9ExhO9qXPZfFfYnm3Tn/A3xf2prSrKrPy4P6ecqrBsm6hg/VvcS//MLA2b
	q4xYc9xksQw+gxaQaZfBbnMQBbb0TzMPoDD+sEyCI+v1PDq0BnklsUy3Cg/1hkKBQ4VYwgJfOEe
	dZSzXQ8cxLSDsy5HKHgaVDzMLmQCBxrsnQd3nVg+XFp6bpDAo9sfEZw8FhGWLyCSMACQA4qGu1W
	ZMLvye37t2L49P/bGFhnYeDBL6hup9LWvlmrURtvu21fla0HIlLUc8ejzZnCY=
X-Received: by 2002:a05:7023:e5a:10b0:1b7:7b9a:d6a1 with SMTP id a92af1059eb24-1c9ba16a5dfmr28865343c88.26.1798762214675;
        Thu, 31 Dec 2026 16:10:14 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm110306710c88.14.2026.12.31.16.10.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:10:13 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	"David E. Box" <david.e.box@linux.intel.com>,
	Vidya Sagar <vidyas@nvidia.com>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
Cc: linux-pci@vger.kernel.org
Subject: [PATCH v2 0/3] PCI/ASPM: fix the saved state when the configuration changes
Date: Thu, 31 Dec 2026 16:10:04 -0800
Message-ID: <20270101001008.28142-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When the ASPM configuration changes, the ASPM core also updates the saved
state of the devices on the link. It does that by reading the registers
back, which goes wrong if a device is in D3cold at that time. On a laptop
with a discrete GPU, changing the ASPM policy while the GPU is powered off
can leave the GPU unusable until a reboot.

Patch 1 fixes that failure. The saved Link Control register of the Root
Port picked up Link Disable, which the platform firmware sets while the
GPU is off, so resume disabled the link again.

Patch 2 fixes the same kind of problem for the L1SS registers, where all
ones are saved for a device in D3cold.

Patch 3 updates the saved state of all functions of a device instead of
function 0 only.

Patches 1 and 3 overlap with patches 1 and 2 of this series by Yaxiong
Tian, which I found only after writing mine:

  https://lore.kernel.org/linux-pci/20261130014347.164678-1-tianyaxiong@kylinos.cn/

That series still reads Link Control back, and skips the update if the
read fails. As Priyank Rathod noted in the review, a policy change in
D3cold is then lost on resume, and the L1SS registers are not covered.
This series saves the values that were written, so it needs no read.
Patches 3 and 4 of that series fix other bugs and are not affected.

The same review pointed out that the saved Common Clock Configuration of
a port can become stale after a hotplug. Patch 1 handles that as well.

Version 1 of patches 1 and 3 was tested on a Dell Precision M4800 with
coreboot and a Quadro T1000, as described in their messages. Patch 2, the
Common Clock Configuration change in patch 1 and the locking added in v2
are only compile-tested.

Claude Code was used to write these patches and their messages, and to
run the tests on my hardware.

v2:
 - Patches 1 and 2: take pcie_cap_lock when the registers are saved and
   when the saved state is updated, so that an update can't overwrite bits
   that were just saved.
 - Patch 1: update the saved Common Clock Configuration of the port in
   pcie_aspm_init_link_state(), from the register. v1 missed the cases
   where firmware had already set it, where the link retraining failed, and
   where ASPM is not allowed for the slot.
 - Patch 3: no changes.

v1: https://lore.kernel.org/linux-pci/20261230061927.1659072-1-rosenp@gmail.com

Rosen Penev (3):
  PCI/ASPM: Don't save Link Disable when the ASPM configuration changes
  PCI/ASPM: Don't save L1SS state read from a device in D3cold
  PCI/ASPM: Update saved state of all functions when configuration
    changes

 drivers/pci/pci.c       |  4 +-
 drivers/pci/pcie/aspm.c | 91 +++++++++++++++++++++++++++++------------
 include/linux/pci.h     |  2 +-
 3 files changed, 69 insertions(+), 28 deletions(-)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.98.0

