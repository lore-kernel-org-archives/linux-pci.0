Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435711;
	b=J6Ml4d/wJnn0k/mP69hfI0AZWhr3yion8OXBevThmrCu7Fl6jKOl1mj3qtToLi+FSGNN
	 HRwNvAA1Jf0x+973QE3GJkWQDWkkn5c1WQ+P1ViNMuBEm1XFfq6is72P84HlmaNFfooeE
	 Llxo2p9t8Jb34nkp+uy2360F3jSQ3zD/qyeREk2ZnclSRQ2/1xe7ZT0RtSjEgyuHyuLO5
	 r4CTrh0NlIf9T+d4FfRlsUuYMJlqK9bvvocrXXbmKywWrsl9J/SOIZrvzElPPl5Nyp0bK
	 MU/ACwRqtoc3mzMjgFNcorkYNq2gCrtb7aqk0joXnLIDsewgJIVdZv+6zeCBnms9NqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=KZbdw7r2z7BQdWkN/ZPAU1mgBp0+mismwE57hxZQCFQ=;
	b=14CJkfPILGTRYlPH/kKjYq/JC0aEo/8f5g04KyrlJrOeocVA888hyxeE1ZDLUviJIyPp
	 /cfvcZQDLIy4JMoJrXVauPhjTdNITNmX3OuTpHxW2xaR62Xev9HTbPV0Sd9rEvzrQynYB
	 tlOc3M9prCzmg6YWjK+R9vfAQYBOP0jF/Ji+IIUSUhszJP2RV0HWug4Lvk33h4XAMDVyZ
	 FhJEp0oYx0oCFu0QVs1Uq0J8cXNFdDg/Sokvnl/xKtG/TMFBA4gk/mEQHdeI/p+zZ2bk5
	 8ZBnw8V9KG8glNkkPAn8QbKHi8nD2jacgT8y3XkITYbVHec3+SU4+VubmfPmOGfxnQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N3PjRa4l;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C69606A684
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 05:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33C69606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N3PjRa4l
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bc4d101c94so1205317a91.1
        for <linux-pci@vger.kernel.org>; Sun, 27 Dec 2026 21:28:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798435710; x=1799040510; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZbdw7r2z7BQdWkN/ZPAU1mgBp0+mismwE57hxZQCFQ=;
        b=N3PjRa4lSRDjzBKdN9J86gBcVfJlVJ7FlWybXdbW+wt0EKW6fXCt2IeJfNz869/4ja
         3mPy0Mf6RWoP4sqdfTvqJHh23FapgW/PVTuKFQbH7j2Ev/miUb0zW3bISVlpjVIxLJoq
         6zuV5KdlRhxTGGf4vLZyJvDXetGbNfRPkIHlbGXFEylkHMi7r+8joK67QlKTzfaYfn9B
         DIT+ezTKi95lcufGCOFiWdisvOtislmTymJ9lexLvx5xn8t7C/+HaP4B2Qhv8alqzIRV
         mbh7tmdUOunF+sWE0VUklE3GvsXyJFGNU/YqemyePbL9PsLwR/iHAALnc73efaskd0+9
         ZetA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798435710; x=1799040510;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KZbdw7r2z7BQdWkN/ZPAU1mgBp0+mismwE57hxZQCFQ=;
        b=NMV3RyKJqRstDr6vVMyJn9ywvXTLLvctKOchoBfL6nYVIeEgphWcs5hwBlMxtqg1cF
         pWJkC6TQAUNw0RdDswXD5O6KrU11h/Z7QSel7v9LeJ5iG/l2jgeD9gEsnhDRWq4bGbVM
         u7SppUHz3QH2wPJ/vn1AczVoQ4SEUoj7cmCg/IxcWVKRnUSKTrxlXTgwVDJAnN9FTX0P
         y7U9MSbgTABKWqz4KcyDBDyGUhu0qDQ6/G7197wXykZOCSwZeTPoA5vJjaX8ZmU2M5Uz
         lwtH3XhXbnWLj3BA4uikFZKcyI5M/dN02YNqQsTjtSVPpxMKan4glxz//6FLphnceO8k
         VsCg==
X-Gm-Message-State: AB4q+uE1GRgMdQi1ikh/NqHHdDTq180MqL3RV1xvvBivr8uD6ScZz9H5
	oXlzRVG8bltFCSsRaLr6dF96nYALy2Z9YiWYmvJ/pSGULxaN9oz7xchMaDCBpPmsZHQbBCv5ZrK
	rBfN127/M8g0shMZhkBmdV7Q9omZXvj2UNs7qK1/NKO3Hq4bTZEWgGKEhW9/pI0xBRzqSeIjYFH
	yA+0wPl90Am5buKPRm7aQ2xZFmsJFQcpBYuBr5z9+IIcCzrDxHHn7fXlR/6/3nfw==
X-Received: from pjsc15.prod.google.com ([2002:a17:90a:bf0f:b0:3bb:72ee:546])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:574f:b0:3bc:2cf:c48c with SMTP id 98e67ed59e1d1-3bc02cfc5e5mr10782738a91.43.1798435709961;
 Sun, 27 Dec 2026 21:28:29 -0800 (PST)
Date: Mon, 28 Dec 2026 05:28:27 +0000
In-Reply-To: <sashiko-outbox-287993@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261224073101.757570-1-cchihchien@google.com> <sashiko-outbox-287993@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261228052827.1171966-1-cchihchien@google.com>
Subject: Re: [PATCH v2 0/9] PCI: Enable 10-Bit Tag support for PCIe Endpoints
 and VFs
From: "Chih-Chien(CC) Chien" <cchihchien@google.com>
To: linux-pci@vger.kernel.org
Cc: sashiko-reviews@lists.linux.dev, 
	"Chih-Chien(CC) Chien" <cchihchien@google.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 25, 2026 at 07:31:20AM +0000, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 9-patch series:
>
> - Patches 2, 3, 7, and 8: no issues found.
> - Patch 1 ("PCI: Use cached devcap in more places"): 1 potential issue
>   (1 Low)
> - Patch 4 ("PCI: Add helpers for PCIe Tag capabilities and enabl..."): 5
>   potential issues (2 Medium, 3 Low)
> - Patch 5 ("PCI/P2PDMA: Check PCIe Tag compatibility"): 4 potential
>   issues (1 High, 3 Medium)
> - Patch 6 ("PCI: Enable 10-Bit Tag support for PCIe Endpoints"): 4
>   potential issues (3 Medium, 1 Low)
> - Patch 9 ("PCI: pciehp: Clear 10-Bit Tag Requester Enable on re..."): 2
>   potential issues (1 Medium, 1 Low)

Quick triage of the 16 automated items above to save reviewers time:

1. Valid / queued for v3:
   - Patch 5 (1 Medium): Switch the four Tag-mismatch pci_warn() calls
     in pcie_p2pdma_filter_tags() / pci_p2pdma_ats_host_map_type() to
     dev_warn_ratelimited() (reachable via DRM_IOCTL_XE_VM_CREATE).
   - Patch 1 (1 Low): Happy to split the quirk_intel_qat_vf_cap() devcap
     fix out with Fixes: 691392448065 ("PCI: Cache PCIe Device
     Capabilities register") if maintainers prefer.

2. Already raised in the cover letter's Open Questions:
   - Patch 5 (1 High): host_bridge_p2p_tag_cap() intentionally fails
     closed at 8-bit by default (including cpu_supports_p2pdma()); see
     Open Question #1.
   - Patch 5 (1 Medium): p2pdma->map_types eviction on client
     hot-remove; see Open Question #4.

3. Spec / duplicate / narrow reset-race items:
   - Patch 5 (1 Medium): Omitting Switch Port / Root Port 10BitTagComp
     checks in p2pdma.c is intentional per PCIe r7.0 sec 2.2.6.2.1
     (Switch Ports do not need 10-Bit Tag Completer to route 10-bit
     TLPs, and cross-RP routing is gated by host_bridge_p2p_tag_cap()).
   - Patches 4 & 6 (8 items total: 4 on Patch 4, 4 on Patch 6): Repeated
     findings on the pre-existing quirk_no_ext_tags() pci_walk_bus()
     walk over live siblings (saved state, D3cold/reset, DEVCTL locking,
     virtual-bus VFs).  Happy to also sync saved DEVCTL/DEVCTL2 in
     pcie_req_tag_enable() (matching Patch 9) if reviewers want that in
     v3.
   - Patch 4 (1 Low) & Patch 9 (1 Medium, 1 Low): Narrow concurrent
     reset races (s390 VF addition vs. PF reset; Switch Downstream Port
     hot-remove vs. host->reset_root_port()).  Open to guidance if a
     specific synchronization pattern is preferred.

Holding off on v3 until human review feedback comes in.

Thanks,
CC
