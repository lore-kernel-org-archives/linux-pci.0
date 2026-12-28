Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482885;
	b=DePx2nAUnHGEgubhFgev5iX4TYCERRjMc8TKGvNMV1i0EquvSKT5rTTqdJj8qY0St+Hw
	 unQ5Mq67kincRGoe8gm9udGkywIKbG7e8IwVC0B4YTmjUwWoVrwBnDTl8In2enhvtc0bC
	 dH/KVVCjfy1kkIsYBChRamuBOpy9noRd6DVpX1OS0aKb6kWn2puY/y6YNVTBDI4Na1iAr
	 i2YZZ60JPuLbAfva5r1gKqrbSHtwv/s4Ja3b2NmGF3/coPr2curW/yhuaJPTdnBNRGR3f
	 NcEqkocOtQZstf6/T+1lzHicZx7Zkhg0fzK4MliKAuACoQnYPp4zCjGRXJZUcQJ5MKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Vp4yuKqejml1MAW2DfBbWXok0h/ndEt0cmveyGwF5Zw=;
	b=Jap2/1dk7X82BMOz/xfaP1n/sAuqSDIUSiem+QNk3AOeVGMOHrbREFo5UXoEMkDhhiWQ
	 U4fQj/YSLDmCHgaKC27tpY4bWTA5S7gbEcofo1tf+mSK3vwT/JrOTthNxyMbNNSNwWFwF
	 AOPDyOJco7vsbgMvS8MLE/z7cxpdIuEz3X2mwSa0RMRJskIeD6w/OjUx/NPzO3nyY2JuQ
	 CMFhgRjMXnf4/SREhsaJHP4b5kdTFjaiJaGTu0BDceRQH2fiQfGXEI07oU0tSjkwq6e8B
	 a/YXDoHLPewIqor5UhC2jL9YcsNYgALlbfaW3FgLrQnd7X1Ddy/eE7r4A+u7oLwl4Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hBiZI53V;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F3A606A69A
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 18:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87F3A606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hBiZI53V
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f7720c6979so75785845ad.3
        for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 10:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798482885; x=1799087685; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vp4yuKqejml1MAW2DfBbWXok0h/ndEt0cmveyGwF5Zw=;
        b=hBiZI53VC42CN2kxQ5uIEjd9qecNpuaXy+7Jv+V63vAauV6Ft9XYpAqlWNyiVeRgBU
         9ci21hvismfStfRel5abNEctHm2eOdfyIZ4tTiVIOZ9+OSFVaVXzKGTeeB8SOelcRzsA
         bFwcgnfPjaZkXvDMPWnNGCsMEKx1VFqRUD3fslyWla6NuthFi4PiC+Fcajj/v8zFDLdU
         UtcQpP4Pa2INDs5Ds7nLb5nVqv1+J7k06/g4jOo3LsZNgL02FoUF/YuukhdblHK3Bejg
         UO/H+/hvbv9b6r1+10ZjqZGMPq4iXLuCR7HOeKWkCOcEZMXmM0h47umc9G2GWIwodoKq
         H4dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482885; x=1799087685;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vp4yuKqejml1MAW2DfBbWXok0h/ndEt0cmveyGwF5Zw=;
        b=xM/MoDYz+ky76AXYVCpKHkKzuh479pTAAoDV0hqdGMpOEkiGGfOo+0jQqH6OTXx2bz
         3BwSFzj1vYKuoBhjQ6yJc+tqi5z3tFuNnyhyUIxkFuuESNzJ0YwyiA8wB/ey6ug433SA
         YUwI/mZpeCRjU2TlZOoQ0xgZ7+B/5cteJBAjs7YBmdCcwso/aV0UAXisriyo6dNYg2qF
         j3U9bn/4nAeJrpdH5VtIcTZW3sTW+/9HAKPOUsBHOmB0uY6ngfy6BHFhV+WOoy6EnV1S
         XaU76E3LnMXp5lBqc/2Ojwa/jfsQoL9p/4asWOYQLK4SBKW0vGMaA4rRg9FQ+72Wak7d
         PK4w==
X-Forwarded-Encrypted: i=1; AL+hErFUz1VfyK51kXVFt3vPAXGFgYrr3Nus7EbuzdYwdwCXSIs6k13gEOyMP7Td32G5MWzoFEp39Nsve9Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgHzaKCE1ypuQvMHom+VWsnl9l+9qFnwnzIaMJUaLCgvtP2DuP
	ti8OHmVoVJgTvcdiwYGrB1jWTl9twVxOWYvjboq6aDzg7mnuUwKMF86wLpwbRCPDGTetjJXuh7g
	Vtsiz7ai+BRh3tqTrdhqWnGvVb6senj6nFw==
X-Received: from plog18.prod.google.com ([2002:a17:902:8692:b0:2f5:1b1:9b20])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:d48b:b0:2f8:27b0:7fb5 with SMTP id d9443c01a7336-2f827b08154mr30494865ad.48.1798482884692;
 Mon, 28 Dec 2026 10:34:44 -0800 (PST)
Date: Mon, 28 Dec 2026 18:34:44 +0000
In-Reply-To: <20261228124405.16736-1-zhujia.zj@bytedance.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261228124405.16736-1-zhujia.zj@bytedance.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261228183444.3159126-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 0/2] PCI: pciehp: Fix reset_lock deadlock and slot
 reset races
From: Priyank Rathod <rathodpriyank@google.com>
To: Jia Zhu <zhujia.zj@bytedance.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	Alex Williamson <alex.williamson@redhat.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Jia,

+1 on Sashiko's findings on 1/2 and 2/2.

A couple more gaps: 1/2 only handles POWEROFF_STATE, so
BLINKINGOFF_STATE / BLINKINGON_STATE (and OFF_STATE on !POWER_CTRL
slots) still have PCI_LINK_CHANGED eaten in pciehp_ist() before the
ON_STATE check, triggering unwanted teardown or re-enable (and wiping
SLTSTA/pending_events in POWEROFF_STATE on !POWER_CTRL drops real
insertions). Also in 2/2, moving pci_walk_bus(parent,
pci_dev_set_disconnected, ...) inside pci_lock_rescan_remove() avoids
racing with a concurrent rescan adding non-disconnected devices before
removal.

Thanks,
Priyank
