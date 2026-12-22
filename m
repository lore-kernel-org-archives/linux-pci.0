Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914746;
	b=qGXc2lkbCg5kR1dTUhDsE0rVm+zq/rqkCMJ37Fb0ZPJ906QBTLSb3nCh+Mg88pSOFhOk
	 EgOVI/HKSHSJYjMViuOGg2IpZbWFnwdAx6KWhB0PqetBTfmNaHRqMH6otn5dn2aQQFseb
	 U5NDSZO0BIlElx/y2bxGO6ERByrxyWevzF2heULIqQRb+776Xr98xopFvYSCHG26uUWF+
	 ZqgO+pPYB/ZOOjCQk3oyn9oQvTPtOvQGtzHmnsJsru+/n7uHpRkFI09EyqkaMmlWggkDk
	 /UPB0zrtgOTi75g/gcUqaUh4Q0U6H9AgGxGn97hJzQMrF4KULcS9pj95m6tm7HekJKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=IdpZBhfbzZhfHzMrVrqL9KJasQWxb6iC/nOZeSKkY2g=;
	b=qQxarzJNQyHk40Mfv79YT0zPsd1w9e/2m15xTdTv9D+r0cLNdDqwVi1QROSpOz7nde+Z
	 aon07+bgSI1wtQaYJhwAJvOMN2IiTTKGT2HlUQ245qYhgawlWXtYhCcDMMzbg/N/xASd5
	 da39NN/EJxRCJalhKdv3z8LSm4hg/RfsXPF+dP6jtWbX3gHZQvmEdGEuVnXadBhZoYDIB
	 Y+cJo40NP5yw0PtOPfqicI0DIY/9GRBiUdo7KgWMcQFtnoCjbVlxCvQA33E7pQ0PR13a1
	 XBjephpgAx8TeTUoXCZGp3w7RUmA2ijxdh3V3KCpXytsYXvF0pmtuUgwMPIs/Qp4IYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LJwmpQX9;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D03606A31A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 04:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01D03606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LJwmpQX9
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bb8581b2f8so606767a91.0
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 20:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797914745; x=1798519545; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IdpZBhfbzZhfHzMrVrqL9KJasQWxb6iC/nOZeSKkY2g=;
        b=LJwmpQX9q+viHYcwybDjjFhMWJ9R15hrsBfvz8I9ZO3aRkSEwHr9uLhnXHWA4Tc4lC
         lbkjLZMCDbpJnXgWJZKM74wEyxD6dYOP9v+mcrMqAUw6lCs+9BfoqnHAeGmCE1xxXx+s
         bXyO5KP6fUP+JB4FggDfE52gHiCRz1gqQ/1CEKAOqF1oGq+K3h9pM+u0YWlhsBreT2Zm
         IqvRHzYELjJ6ux00GysG3ztj/l2Q84+ZAmKiibhwxejMTaHr0vp6tOog2zcjlJUss8cD
         NPPa153HRddRqOtdrB0tILelztrypWcBTFC9GmJ2dr9qCLOQDwMZQpMmcnSpQJ96g5SE
         VBmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914745; x=1798519545;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IdpZBhfbzZhfHzMrVrqL9KJasQWxb6iC/nOZeSKkY2g=;
        b=pKuVXoJf1HlG7MaGIVwtDuKDo6TSspoAWjIqJu3qQxxiArIqsV2QE5ZhP0z0aU5KI0
         ScuA1Nt1M2g4BhRo+fXexzhgQEvtCXgVFc9sSGAFIArvS2H1m5xcYZv+WzLBIU8eoF8/
         QUb4TBpOyCfwyVTFizAkf3BDUlxiQjQ07BWY6siEddItifwhP60XR039wv32yEhKjPVL
         1/PGbr7PjAMddt7z1TaZZA6CCq8hnJqzfYxf7Hy1MXeWI8BJi1cgEneqonfMdWv98iSP
         nCw3c8xpDKtExAzE7i0rQlZ/8BJoWgCk9GQLl/L8C6YARvBUVAY9xGhOJ+pHTw1WaeGe
         2Wog==
X-Forwarded-Encrypted: i=1; AL+hErEju0Kdf8q3iZPsGhwVWsFyVmEKE5HRJXEH29uwqg+xMqu3GhxNxPnd6CjLsZAMH/Vx0VRiM388Pys=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEqSddXdOagbps7+CR5h51CmqLMNYJy4gsZP2hDaVW2m52WqPe
	I777zi30IihXBPwAGJGInaqcHvdkcKfAV/+R9ApHE4ibfB+5do0c/kpPQVElCBD2RVy5KMrQfhh
	B+89KWJ+sDad1S3vC3ZSTfOON4zSSJqbEgw==
X-Received: from pfbkr12.prod.google.com ([2002:a05:6a00:4b4c:b0:8e0:aa8c:9a06])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3b52:b0:3b9:6f50:ab4b with SMTP id 98e67ed59e1d1-3bbad9d3004mr1383190a91.8.1797914745172;
 Mon, 21 Dec 2026 20:45:45 -0800 (PST)
Date: Tue, 22 Dec 2026 04:45:41 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <cover.1797914708.git.rathodpriyank@google.com>
Subject: [PATCH 0/6] PCI: Avoid accessing unresponsive devices during
 capability search and resume
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When a PCIe device becomes unresponsive (surprise removal, dead link,
CRS wedge, or stuck in D3hot), config reads stall until Completion
Timeout or return 0xffffffff. Today, capability searches and PM resume
paths keep issuing config reads to these devices, which can cascade
into soft lockups and RCU stalls.

This series fixes six gaps:

- Stop PCI_FIND_NEXT_EXT_CAP() on 0xffffffff instead of re-reading
  0xffc 480 times (patch 1).
- Skip LTR and VC extended capability walks when no saved state exists
  (patches 2-3).
- Check pci_dev_is_disconnected() before platform power-up in
  pci_power_up() (patch 4).
- Skip pci_restore_state() when power-up fails in resume_early and
  thaw_noirq (patch 5).
- Bail out of pci_restore_state() for disconnected devices (patch 6).

Tested on QEMU q35 with e1000e endpoints behind PCIe Root Ports using
a pci_bus_set_ops() test module to inject 0xffffffff / PMCSR 0xffff
responses and disconnected states, verifying that the unnecessary
config accesses are avoided and normal e1000e resume still works.

Priyank Rathod (6):
  PCI: Stop extended capability scan on error response
  PCI/ASPM: Check for saved LTR state before searching capability
  PCI/VC: Check for saved VC state before searching capability
  PCI/PM: Check for disconnect before platform power-up
  PCI/PM: Skip restoring config state after failed power-up
  PCI: Skip restoring saved state of disconnected devices

 drivers/pci/pci-driver.c | 12 +++++++++---
 drivers/pci/pci.c        | 28 +++++++++++++++++++++-------
 drivers/pci/pci.h        |  4 ++--
 drivers/pci/pcie/aspm.c  |  5 ++++-
 drivers/pci/vc.c         |  7 +++++--
 5 files changed, 41 insertions(+), 15 deletions(-)


base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
-- 
2.98.0.rc2.307.g244b56dba8-goog

