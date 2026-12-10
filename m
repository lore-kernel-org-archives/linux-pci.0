Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905546;
	b=w/LII9w5esZ+Kioptrw1aO0tOw/LwFq1b3HVwgNuWvlvvQtOBS0bzzZZmxnT4Hn37cvM
	 HVzzgyZgdunb2WmAsUVwFOonrFPqA1hLQ0mGpU3ECLlvZ1EZbLlg9O6aQIZGCeLNaXIPq
	 loaAa3zAr430a3yYTv5Yyay07bRWir8DQZNKKrGWIpGrZuuOiWZotA6syd5BMD1SK+UOa
	 ltCMtdTlr59WiBBDz54tw+7OJY2IiIck2O9EGHz2er5qnB3EEE5PSm+rEvJLx2s7sE3AP
	 M0yCt6yFEZq8ySVHTCoqqcyzo6iEhnE+8Ueiv+N5oP5iIShF8D40iFd7FjBH9J8LUPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sfe3qR/VuqZrcIIv9wO+odL09LZ/kMf8Ax9jG0dLMMA=;
	b=Yn0yVHAkucbteVyyh9g9u8DpmVNNxZuiAtuY6W8MOlEHL0SB1Cj0pa9FzXS8Wm6I75rr
	 XQ2mh0gg04tKb5TFpbsOaAsW+t6K4/Sk524E1q0anBehWhYBU6WDRH9lP/pYILBvXvhSa
	 XeIt7hfxGI2ElnQNwWiHn5fmiZxvzU2MnyixVxrQ1NX41ceuUHI6Nr+rNFLOGDFuh8TOd
	 MDdLPy3ocj3kGPZARmrTuVBpESCyHoifDmd6LiLWk6dGfkqf/kTaay9SiIy2oz3VjEqtl
	 vNvPICUmjweL0RvcOW+kLxcJypYUlrRoRnsSmpkAM2HWbJeJ2Kz91a0d0q+Fm2zTK6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LndqIZ0w;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94117606A31D
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 12:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94117606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LndqIZ0w
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4d07494b0so9618777b3.0
        for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 04:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796905544; x=1797510344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sfe3qR/VuqZrcIIv9wO+odL09LZ/kMf8Ax9jG0dLMMA=;
        b=LndqIZ0wo2C6Jorj46xUB9qZ+8JJaP9VTNzIvMxXOwdgQtsbJY40XandHIRaPGBzRK
         GQr2p5BYvQ+FcFcWL0AlzsO7zET6+rZj91G8zObqvNDwPHwyhRQTZWu4HqCbfTmXXDAe
         ix6JQnK/2M5egGd3x37i9zhmZeBAJX/FAFW3i5kJVPI0zSQ/uUBCORw5zS9iw/eeAq+0
         8uEToGY2NsbB2eaf7GOpxdVpkepOhfXmyw8bza/EHqCkGzr1Z6Nsdxa4LFRJZwvxUOqy
         2VPjUjP6IlN+n9I4dEMkZtItjV0broOxxDP6xkzXEo5xaEKbo2piAOOIdNY8KJrUiH3W
         rMzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905544; x=1797510344;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sfe3qR/VuqZrcIIv9wO+odL09LZ/kMf8Ax9jG0dLMMA=;
        b=qJXxRGCFVYNJwWRIIWkus/9MCTIla+8N8E0NMQ4ehshaAVieHWJwjk84Cx9AsUEAXg
         7v7D0C1vQgTMK5WdXSBTcrOt8AgX64QVTh0mD0w2IPtXQEYL+rJg+tEUlpfYWgvkI6ei
         3YW896G/5ISi9tH7W4b/SrWRu2wYXkG4F2MUwiNTRD4VKzNXE9HjsRL1Vp+yvKIOwSMS
         9onEjraeZpl4KO9b64Qm2rhBOL1zye8a22vyG8nYNj6I+OO+lqvJK4iQgz6pu95wzZZN
         H/6PjA3RIE3fmbRlZXscrOs9hDkf/kRbuv1euhOvtXQPXy/5Soi4tJe+HqwURceEyIWe
         l6lw==
X-Forwarded-Encrypted: i=1; AL+hErFg+Tn9aVZ/Vtt+84mb/7tRqbV7qjCSqYVcod5NpI75DnlHxIi0sCdc/Zp3GMu9GolFjyc2Snhdx4M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HqVopRiKJfHnPMFUdGcTpyvHDuE75uoysv+JGZwV7vVP87z+Z
	SAQK3O/rJWtHuJNuPEgfLlkV5RDqmmhl6EyrH735dSyhwz87kgT/I6gQ
X-Gm-Gg: AZFdTZf48u5xX1zk/Qz76nOqax7R08gGR29tlF+Ljsx7hpIi4GUBqQlUbCg0SzgjARm
	wBQO46DKRmXNjcc6v54HK08geHhThHhsNDh4kU+bEyiCwHSJzwLHBuqHOtq1VbfrXuSnNdIw4P7
	K5p4rjMCWIgtPcs+mp49nhzPdxFz5b+oOKzOIWN+hYCGJEOPLVFOmp0bxDiQTpUQMjPQhQ/jCKc
	jXvgJo3j7WaQ+n00TKf3+LwFbZspk9D8ZAWYLWxzLQiba/lUnG8Kb8yzsqrkt2Kulj+MwXCYkFD
	tDQMS9i5VkFrz0h9WG5SNou5mTX30x5wWt+zbLlvmEehhyum2sONNXBIp9SIXKsH7OIhf0kmZIK
	TtpGqjnpzox8ugU5zdIJA4/GWP69ezozlS+lctw7Qdzxo90UW8uCTwNsik/tIe1m7mTlFnkbVYb
	a6kgMGLJc5/ldcgQlrzv2bFmcqARL0b8DAFTo640QBDJ5CWEzSTGR4ABFL6/mhttnL414pcL4ar
	3k6NVSpCAlHdCy9LMPXgjpxGGjfFW3MipRXdR1Rx5apQQBQgYb+oy1Va9CxuMaeH8QdDZd8ZvG8
	psi7aRbhGmSZFfVBcZqOWGm3s64IWhTrdFHvpZKHF5BXsUh0p9H/cWfB/nLO1G6JCiMBHfsYRbc
	jav1fHqBvfeTr5XFIwG7CMWLOn1sPHAFhqCQY1994wZ9LlhAyl/tqzfUXWrw5yxTF+/lto8DcCN
	sagRUCVIskmcSGpJ8wQguuPRJmNk9kY6oGzRvHVu4a
X-Received: by 2002:a05:690c:2612:b0:8b5:4dbe:283b with SMTP id 00721157ae682-8b748572300mr11198527b3.4.1796905544486;
        Thu, 10 Dec 2026 04:25:44 -0800 (PST)
Received: from mando.xantu-atlas.ts.net ([2600:1006:b06e:3429:3008:2ff2:3872:bb61])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ceb7esm23312857b3.33.2026.12.10.04.25.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 04:25:43 -0800 (PST)
From: Jorge Barnaby <jorge.barnaby@gmail.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>,
	Daniel Stodden <dns@arista.com>,
	Krzysztof Wilczynski <kwilczynski@kernel.org>,
	Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/1] PCI/ASPM: release a bridge's link state when the bridge is removed
Date: Wed,  9 Dec 2026 23:31:09 -0500
Message-ID: <20261210122521.17130-1-jorge.barnaby@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

A pcie_link_state can be left on the global link_list after the bus it
describes is gone.  pcie_aspm_exit_link_state() releases it only if the
device being removed matches link->downstream, so a link state that is not
released by that path survives the destruction of its bridge.  The next
teardown under the same root calls pcie_update_aspm_capable(), which walks
every link under the root and dereferences link->pdev->subordinate -- NULL
by then, because pci_remove_bus_device() clears it before calling
pci_destroy_dev():

  BUG: kernel NULL pointer dereference, address: 0000000000000028
  #PF: supervisor read access in kernel mode
  CPU: 0 PID: 132 Comm: irq/46-pciehp
  RIP: 0010:pcie_update_aspm_capable+0xae/0x120
  Call Trace:
   pcie_aspm_exit_link_state+0xfd/0x150
   pci_remove_bus_device+0x112/0x170
   pciehp_unconfigure_device+0x1a7/0x210
   pciehp_disable_slot+0x66/0x100
   pciehp_handle_presence_or_link_change+0x73/0x380
   pciehp_ist+0x1bd/0x1d0

  mov 0x0(%rbp),%rax     ; link
  mov 0x18(%rax),%r13    ; link->pdev->subordinate == NULL
  mov 0x28(%r13),%rbx    ; &subordinate->devices  -> CR2 = 0x28

The patch reaps a bridge's own link state in pci_remove_bus_device(),
after its children are gone and while the bridge itself is still valid.
That enforces "no link state outlives its pdev" regardless of *how* the
link state was left behind, and logs when it has to step in.

I deliberately did not try to tighten the free rule instead: I cannot yet
name the path that leaves the link state behind.  Candidates I can see are
pci_function_0() having returned NULL at allocation when the bus was
scanned from a slot other than 0 (then no device can ever match
link->downstream), and a re-scan replacing the pci_dev that
link->downstream caches (pci_scan_slot() reuses existing devices, so this
needs a removal first -- it may be circular, but I have not disproven
it).  If reviewers would rather see that root cause fixed directly, or the
larger lifetime change (freeing the link state with its pci_dev, as
suggested in the August 2024 ASPM sysfs UAF thread), I am happy to
rework this.

Observed on a MacPro6,1 (2013) with an Apple Thunderbolt Display.
Hibernate (S4) is the only sleep state on that machine, and the display's
bridge tree is torn down and re-added on every resume.  I have not been
able to reproduce it on demand, the trace above is the one cleanup that
was captured in full (kernel 7.2.15, the crash site is unchanged in
mainline).

The patch compiles with x86_64 defconfig both with and without
CONFIG_PCIEASPM (drivers/pci/ builds clean) and checkpatch reports no
errors.  Its one checkpatch warning is the missing Fixes: tag: the leak
predates the current free rule, so I did not want to name a commit.
Testing on hardware with an MFD switch upstream port (the PEX8717 case
from cbf937dcadfd) or another Thunderbolt topology would be very welcome;
the new "ASPM: freeing leftover link state" message in dmesg reports the
bridge if it happens.

Regards,
Jorge

Jorge Barnaby (1):
  PCI/ASPM: Release a bridge's link state when the bridge is removed

 drivers/pci/pci.h       |  2 ++
 drivers/pci/pcie/aspm.c | 44 +++++++++++++++++++++++++++++++++++++++++
 drivers/pci/remove.c    |  1 +
 3 files changed, 47 insertions(+)


base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
-- 
2.56.1

