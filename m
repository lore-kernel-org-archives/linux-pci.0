Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744741;
	b=EB+eX5UUX5UsDX4/1CWmyKg+jfSd+YY8rUW7WA36UrikqlJibQVz/Kh920tJaCrc+Rcx
	 8E8l5lCrLtXpPVb71R76xAYahIXHfNCGFDoZlfqyqnJ++E/iGkver0jHRSLzITawi9DZi
	 /YWiAFj6NhtbXqHvu76yHHAnPVS1n9YnexnknfOZTEuiw6v/PoJaxd4oaM7Vzu6GpZvC9
	 qDCWEjq+BeG4qYDuwxmfOebVB/HKBA4aVQR/lHruWH7dC+i0an4zJYi3GuJMhXjyCLhTi
	 bcsKI3R9nqUC6EbVbyLIMM39Wv/Zatv/o1Wtxc/nUbbM0VgYX2O/k2Din7cSkwXGvPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=gIt9Yo8n1hsWciAgAU8A450XKR4Pbe4ycCPbeXeh7uY=;
	b=Fr2yCnznXZj+wEFUfZ3KXZvwq6Gk26UMAsutQNyYwH0GZTX6X+ssSowPI5ethxUJcpEb
	 4stJ+v6J0rSiFrMcmgV+JoQyuyd4+hw1VjYssVxBiR3Xw/9sOuEV/BOTTDiAaIdeubDMn
	 htCFwrTJxExof1YEx2+eGtSa+NG3+ztJ71AsA9KwULjIpm2WbSEwz33fGMo5fNuMAY6uw
	 +XSObvx7IzpMCHKtLW4hyZUpwt+AsKHq77d1CAdPDSh3fbqClTgsjBqJMXXxAAIEi+SId
	 9Qrj+2duccSec13Myb0nGFrBEB26RMp9zYkYd43gWZuAhTEAyv1aXuuL/tkIQfUuEeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=neHdVGrk;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB819606A683
	for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 19:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB819606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=neHdVGrk
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f2276936b2so4154030b3a.0
        for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 11:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798744739; x=1799349539; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gIt9Yo8n1hsWciAgAU8A450XKR4Pbe4ycCPbeXeh7uY=;
        b=neHdVGrkeFQTPQI8jiQ071XFlEnou2maIgEjT4XLzLtyKpaepbjHUgJQ0Lfmyf78IS
         zcvRoq9fD+AGdQAtND/Yf+vtl7ryzDrjw1TivEU2ITXrS2TqzSNTq0gt0GyHGqRoxrju
         DLmKO6hwMp48ZSucLb4dRmMn+i7c7kRe3ii8lt5aD/RoXOE6o0wCU0gttUWORVR0p5KO
         WTyy3TGtbnw/t3eIDq3E5mztel5kcg/v90jH4lW4NP8DiNsMUNtc26DE5AhkmC6noWgW
         lOmvJgTw3nk1oJXkz6YmdQAwwc3Hl8H+WakZgkGaFCWpk0UNcXGDx/OB2xiV+BR3RhPo
         FDFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798744739; x=1799349539;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gIt9Yo8n1hsWciAgAU8A450XKR4Pbe4ycCPbeXeh7uY=;
        b=QN7yVx+lraVJ6qWaghLvF/6aQ+G1TLJpkLqS4HLn5SJyN1XSjFArNLbY8WKFUXUNuB
         TQfTi2OLesYXhWZ5Zm8BB4YIOhobDfJFanJd/KlChQD5bCV6q+eHIy1yXl1P48Bz7owK
         MzddOHkYrCyed9o1IaFEDTIIo48wMTteSPbouSAFLH2K6JYNb1iQIufrDGWhLWmGTrri
         eGGUK3SYH+3nY/NqSzRLY9PTk1qyKAmhjtEsqfE8JflPzsufMMGu8+69RvclxnzBZagY
         EMcprZhStKSyS3WRmKAgw8hS1LYq7dZdMFMCvp6CYGtMRLmj21r6oLO8CFLLZ4wrIyK5
         7eQg==
X-Forwarded-Encrypted: i=1; AL+hErGZ74AchS4QB7/zgSjYsrGO+t387mzxKfUnkcQHP/wDYnY0+5WIMpBc8eTzY2AwwbPiVQbRp5kPRUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHe4NyHUAhfV2R9r/UKxVQYgdqig0YaChgW5DbAYi7wHCViFjxL
	7PDVUZyP9fZzl+nte60v2JPKeQ7E8QEZH+Bwls793uvnEXlhFx4uKXQHDQQZ9IdPAi+untunz6d
	MAaf0apHXaDAKoQEqNjltR2vvFL0SGhaJTQ==
X-Received: from pfbgq36.prod.google.com ([2002:a05:6a00:3be4:b0:8e0:e5d2:f72a])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:2e92:b0:857:72f8:dc91 with SMTP id d2e1a72fcca58-8f274c6544dmr24328865b3a.18.1798744739343;
 Thu, 31 Dec 2026 11:18:59 -0800 (PST)
Date: Thu, 31 Dec 2026 19:18:57 +0000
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
Message-ID: <20261231191856.396318-4-rathodpriyank@google.com>
Subject: [PATCH 0/2] PCI/AER: Serialize AER register updates with saved state
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Lukas Wunner <lukas@wunner.de>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, Dan Williams <djbw@kernel.org>, 
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>, Dave Jiang <dave.jiang@intel.com>, 
	Terry Bowman <terry.bowman@amd.com>, Robert Richter <rrichter@amd.com>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This 2-patch series fixes races and lost updates between runtime AER
register writes and the saved AER capability state restored after reset
or suspend/resume.

Summary:
1. Add aer_info->lock (spinlock) to serialize pci_save_aer_state(),
   pci_restore_aer_state(), pci_store_saved_state(), and
   pci_load_saved_state() against concurrent AER register updates
   (including softirq pci_restore_state()).
2. Cache the saved AER state pointer in aer_info and convert
   pci_aer_unmask_internal_errors() to hold pci_cfg_access_lock() and
   aer_info->lock, skip disconnected or D3cold devices, and mirror
   modified bits into the saved state so reset/resume does not re-mask
   internal errors.

Testing:
- Reproduced the before-patch failure in QEMU q35 (lockdep enabled) on
  pci/next (82b2a2eebcde): pci_aer_unmask_internal_errors() lost the
  unmask across pci_restore_state().
- Verified after applying this series in QEMU q35 with lockdep enabled:
  unmasking persists across pci_restore_state() while preserving
  unrelated mask bits, D3cold/disconnected guards hold, and standalone
  boot completes with zero dmesg or lockdep splats.
- Verified per-commit W=1 C=2 KCFLAGS="-Werror" bisectability,
  kernel-doc -Werror, checkpatch.pl --strict, and Kconfig matrix
  (CONFIG_PCIEAER=n with dead-code elimination check, CONFIG_PM=n,
  CONFIG_PCI_IOV=n, CONFIG_PCI=n).

Based on pci/next (82b2a2eebcde).

Priyank Rathod (2):
  PCI/AER: Serialize AER register updates with saved state
  PCI/AER: Update saved state when unmasking internal errors

 drivers/pci/pci.c      |  13 +++-
 drivers/pci/pci.h      |   6 ++
 drivers/pci/pcie/aer.c | 145 +++++++++++++++++++++++++++++++++++++----
 3 files changed, 150 insertions(+), 14 deletions(-)


base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.98.0.rc2.307.g244b56dba8-goog

