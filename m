Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626959;
	b=4lHwrmSNSg3Sq7aqrG15Wz9xRoIud2JvTbFxuNZZgwyycPXqpRTR43hQCjy1eBa6yZTv
	 229XMyMiXOs/aeg468jgAoS9K6n9HVUITM9fv/Cq1UBSA2zZDguvOQBx63Nww4UTweoUC
	 Cdl85iSjzsUGHt5dOx9kvrFS7YTYosSLCIj3wIkXSJZ8trlmbscR5HRbojbt9TDIFq6iw
	 nQ5NoD3z9RjD7JWXrvoTWZiaLkdGfDJurXUjtese/AxBHvslv6bCB+dzsqcLwkoLZ4ayg
	 JcoQlVFwIJYAB59jSIqCKTyGg5HGfemGaXHQGXvmrTbIGQtoT+SRdpCgNIwLHWJMuOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=9P4nADDYfcAlApSC/pVbSrLkq7iZnV1jkRD3lyOJaPc=;
	b=kjpFxYCACtRZer54pCzRGiS29+HYbq9IS8XX8dZksgoBANSvO+ZQqRSmLrMsuO2x4Yiv
	 LfTX0XRTlpj217+OA3OESNAJqo0PxHS+cuEJSeVUf/vYNH7nvoEIl6g2GmF+vGSGc6ajC
	 nHmdE+gQNyCzskI5oELn2xuLmzwgu89+USedAvNQsxihLQDkbQz/H08zTKBj51QPUsozS
	 xgqQlD1I/jLf0np2Hs5TCWeH45CThMrqdli4vK9BCUvY0E5UEmaOVNKYkY/fvKn7+ft/O
	 WvstH6ndZjoVhbZhEy92A8YI/oOrtiZr8BGJ4KNUR+QbQYJenUZ4R0EPr1b0NquiEhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WPMyRjIS;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B95ED606A332
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 20:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B95ED606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WPMyRjIS
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f17334f36fso21349275ad.3
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 12:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797626958; x=1798231758; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9P4nADDYfcAlApSC/pVbSrLkq7iZnV1jkRD3lyOJaPc=;
        b=WPMyRjIScOrgTdcRpIRAeQDMHKQPxeuD4xsWGxuZg9l/29wqYooJcbhkBQMF9KM1sP
         w4W0xqzybZz8ZTZEuaZZdn3fZ15+9dJGl7dBlKiMKff1JX4wBvi8TVc1hMAZkqyevULV
         N2Sws3/r0xAYwx8v0w6w7rcVZqRa9TlIF00qc9A6DG68BMerIhAXeqvX7LkvIHsNFGSK
         I9XJijup+E+IMdR/qx1uBezfhDKXUHC1KJPmpxJeIa+qeNsLoNzeWWMf3uSogfoCTjdT
         HcsCtVzzSwHyklU+mYNxMUNttcHOEVXczkNv4hFR6rFxQiuUtH0hLJ523mjLGcf7YqZp
         GmrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626958; x=1798231758;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9P4nADDYfcAlApSC/pVbSrLkq7iZnV1jkRD3lyOJaPc=;
        b=f5iMsJWPJNwybvU9la0bBYPEgZ6MNxN4PiglzinlzhrLR4u+YhGvFmZgzhrXAEm6k2
         NZdKppA82FFkXtJM64iUbJYCtvFcMo/qmyW6jTf6H/GwsfI3INn8dSMc+Ffb281FK0GO
         ObtenEnXDrcjxjVywVWWXbhXLuKn5Od9PkS9w6kSRm4mqwKQDEpiOFj/hSPjIb/aQOQJ
         tuF2kTa08PLM3YpU+5jUPX5y20YbcXLW/GvPftiXsm2wNK4SbndPrRu35eMsMbGdmmLJ
         W/uJn/mgBkb27qYygm/gxz5ZKuRnnadzs2BxoRyCd/iKTjs5jWtUqkNw8gH0+EPHXC9k
         vpPw==
X-Gm-Message-State: AB4q+uF7SZY7aLV0UYCW9t3HnyhO9GsGqrB6wWd2cPD/n0e0h4CzmGW2
	j/aNSET+v8iOx82VcV5i9X3Bt/l2eRzR/w9LxWDmKMdi5Ij5Y+v+ouuMMuaD4X0RxUsXvzgbLhU
	+40TqAw6PVR9/Ph0pxZgTp3pi7akx/pqTjw==
X-Received: from plbmz11.prod.google.com ([2002:a17:903:350b:b0:2e8:4252:d40c])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:f64f:b0:2e9:6788:9381 with SMTP id d9443c01a7336-2f56b44dd9cmr30030065ad.7.1797626957968;
 Fri, 18 Dec 2026 12:49:17 -0800 (PST)
Date: Fri, 18 Dec 2026 20:49:17 +0000
In-Reply-To: <sashiko-outbox-278179@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218161848.1123809-1-rathodpriyank@google.com> <sashiko-outbox-278179@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218204917.2829574-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI/DPC: Handle containment triggered before port enumeration
From: Priyank Rathod <rathodpriyank@google.com>
To: sashiko-bot@kernel.org
Cc: linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Good catches, thanks. I just sent v2 removing the dead t=0 LNKSTA read
under IBPD_DISABLE (fast-pathing PDS=1 and falling through to the
bounded poll on PDS=0) and clearing residual PCI_EXP_DPC_RP_PIO_STATUS
after dpc_wait_rp_inactive() when RP Extensions are present:

https://lore.kernel.org/linux-pci/20261218204843.2828619-1-rathodpriyank@google.com/
