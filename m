Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798697902;
	b=tSpkvnnPUdec3QZdWYk0GqBz9WzE65BRsqBVYQbPCVI+xQwax+4ja/GCkMrCSmbeMY1V
	 4HdM7QDAH+tTYM8n/id2XowG5A2rHU1bJU9Fkh+xDIppL5epaxrcEcH2hshU9zG2xQW0v
	 IANXiuwmTYU3UYTwFjZ/4PmnfvSxzd0I7G44s8kmO6+nKEgLwMWRwvzmd+va/dqOL9/Fb
	 W48WxJjGlwu+XwWVZ4ZyPPT13WPp14aqE0mqqhqcBHi1j7LBsW2dMrppSI4nN/ksfP7bx
	 mr78DTahHY0iwWQ2xE0Jxncqyp4cMzEJma28Z13ys3sU7KnPYvZCx3CIXvB2QtsU7Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798697902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=BCg+Qr83T9ern7Wt41G/DhJ0v9o9qLDUhc2TXKC6oBQ=;
	b=j77flCGVM5U1sQKF6vpfQ260dNosAGbDrkvcHs/LDSTSorQCTdJjW4UuQImQZib4L4WW
	 ntraBF25QNWd+9M0yz3KRGxVpJQMWKqyURwxF8jbqop9AH5dtvLjBLX5PgFX7p42N0WEc
	 oTxReD1GfP1VQ9IoVjRStYNzJzoYMvadCFSDDt3ewFE0AYNRAetYqMpHAj2iYzk1nPR6z
	 V5sbvSNHYwS7NZMeM7nGi+b9ewr1wVwaKgei7d1vnHXom3K86EIO30OsmP8KOmI2SSZi3
	 qlZkFAggUOOCVypLN5gQj9F6pQDtp0akIQxdmU8V3uEtPtUVK7DHvuHl6mFglbshknQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lw0AMBoZ;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF95606A31F
	for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 06:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDF95606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lw0AMBoZ
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbd9ebc831so5661130a91.1
        for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 22:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798697901; x=1799302701; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BCg+Qr83T9ern7Wt41G/DhJ0v9o9qLDUhc2TXKC6oBQ=;
        b=lw0AMBoZm06AZz81oFewwWcYnAiUXXnGvk/dA3GyPYeCfgvr6uWdLbwBUZWA5/o4v4
         /smfP3zunmKTaHxn9VhgfvPoPnePGfX5evsi6WCGtuOWv7D9LoRG+j8MnbhoYnEGA2/h
         fXgbwKYrOmU5PDFE4NL5BzCq2i2p8xiDGO+fX1HJaGyktfxSDezpT8lzU5ENzBbHg5gB
         k0rghhs7l2OGvzYSKMSaRnxb7qagM01HFb9tFN/hXNg+6LNEWX1y8NGSdAG6Oy9z+tzY
         G20kQBbOdNBuZkgw6P8E2uwnJRU4T1O9DXVmYgzbU/e4kKJRTa1jIVEujiJmrRSZAw5j
         2Rsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798697901; x=1799302701;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BCg+Qr83T9ern7Wt41G/DhJ0v9o9qLDUhc2TXKC6oBQ=;
        b=x+bA2rLVobcLk0wKxlWg9r9RktGwvTUtHw11HfESbk+h3daDg8NN7fyPVtKTOyKTVo
         kW6N/8E5bgY09XAjo9G+sm3MOEgh0Yv9sVeYPpxcw8FJan7MnjsSGMMVZKTyoxi+AW7V
         hfHDNPluGQzi0XcymF2tASA6HKC5Plt1oQe2TDEVrHV70Dqo2I0L6rWLylGZSmkzCyJR
         MHWP9kyKuxmI5XPf5q1lwBgWFJdefuc4pnhDrcNoPUTcF0EhD++Iki/KfdgiWTvYMk0L
         InxW5sKvAxkhtAfk0d3HGnfceA2LY+gmviIPZ65JD69CVUJUgK8kWlWJ/a2izE8PAPH0
         3vVQ==
X-Forwarded-Encrypted: i=1; AL+hErERIRx0BiixZlzNrpRcA02XfIOnl9hP4ahX/6OANq2+gckOvl8alMxHRk5yJpuBM42tUz3O5Z+Otdo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGax7fZxZHl/+Jhrv1A7YnaSZ8iuXosr/8e/uKq9nNPSDINCdkE
	scIqrd/Phc2K3hM+eP6xuB1eShuQ7f9RvCxh7+XtRJ5EX03Aht1Emfz8NIzvPEZEA5CXErobKdw
	3HXv/VFnsrgL2ZACZyWSgGfrJErrknHs+nQ==
X-Received: from pjbgm22.prod.google.com ([2002:a17:90b:1016:b0:3b8:cf9:88fd])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1dce:b0:3bb:ac72:12de with SMTP id 98e67ed59e1d1-3bbbb458ceamr21507119a91.15.1798697900865;
 Wed, 30 Dec 2026 22:18:20 -0800 (PST)
Date: Thu, 31 Dec 2026 06:18:20 +0000
In-Reply-To: <20261230061927.1659072-2-rosenp@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261230061927.1659072-1-rosenp@gmail.com> <20261230061927.1659072-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261231061820.3689744-1-rathodpriyank@google.com>
Subject: Re: [PATCH 1/3] PCI/ASPM: Don't save Link Disable when the ASPM
 configuration changes
From: Priyank Rathod <rathodpriyank@google.com>
To: Rosen Penev <rosenp@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Vidya Sagar <vidyas@nvidia.com>, 
	"David E. Box" <david.e.box@linux.intel.com>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, tianyaxiong@kylinos.cn, 
	linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Rosen,

Writing the programmed bits directly instead of reading LNKCTL back
from hardware is much cleaner for the D3cold case. A couple of things I
noticed here:

1) In pcie_aspm_configure_common_clock(), the pcie_retrain_link() failure
   path also returns early after restoring parent_old_ccc in hardware.
   If parent's saved state was captured earlier with a different CCC
   (e.g., empty hotplug slot at boot) and firmware updated parent's CCC
   before hot-add, that rollback path leaves saved state out of sync
   with parent_old_ccc. Calling
   pci_update_aspm_saved_state(parent, PCI_EXP_LNKCTL_CCC, parent_old_ccc)
   there keeps that exit aligned.

2) Note that pcie_update_saved_devctl() (drivers/pci/pci.c) also RMWs
   cap[0] in the same u32 save_state->cap.data[0] word without locking,
   and pcie_portdrv_slot_reset() calls pci_restore_state() on parent
   without aspm_lock or pci_bus_sem.

Thanks,
Priyank
