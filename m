Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376596;
	b=Zpx4aLNYqs9IOqicrQQg88q0lzSOV72E+Jiz8Xbr2/aLFHeWLojnB1j7dl0x+2iB5OIy
	 vM1rd5OMUlD+Oz4n3rVz7Rir3zRBvuj4uYEkkMfv633WdepjE5tyCV5pn4TP2/n2Bj6Kd
	 SoLaVYhpeoqGzd0AclGahRQFzrUkAsX/Of/5RwPykDlhzlgB6zTbC1I2VfRhd4nqoygKM
	 J8UT3fJKCunpLZTVuRPoPgQtHUKKONdGGwhQ0faX42hCA64S5zy7HoX1S8SQ0fQGuXOU3
	 zXAqAqOqMDmkMb/zjWJvamJYrqJxgaDIsXpt+3S/OiThZayHuwNFBOmwx2hsAjoBXtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=allT+cXub1u/cs4GkIfzQgRLRnEIgZOMIgSHEVosm7c=;
	b=4sOtHOWBP6z03z6e0pzPFwqYHj+f3TCqzGUduEvjjQOPaXi/vw/gHXLd1Ch9m9kiLhYI
	 ri0sRTYzCos1Yv0pnnXXPynxnO0dDXDLzzAlWIUPVPP2Wjl9ZzqT+o3sWGSkuPUtnR9D6
	 6vXtPYi/kod7s/+Ze2U95KsL347sFlnTJdtdtPl5OHfI1rfaRSU3jXmYDfcl6w6WL5O7a
	 hZKK7bvGhf6EZdX02EZm6dj+zypukBPE4UW7OEqdlGZ09dfssMLX1tYC63R1pzWdyZn0o
	 MSmbZpQR1z0+p9DPZ80yhbB7RsE9Xz1tOSqJJ/EpnkfhSB1qkQl4OSpCemseXcWO57A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jNdhxVlj;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81F5F606A336
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 23:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81F5F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jNdhxVlj
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so1390692a91.1
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 15:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797376596; x=1797981396; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=allT+cXub1u/cs4GkIfzQgRLRnEIgZOMIgSHEVosm7c=;
        b=jNdhxVljP4+Y3wjzKkYdzZB5C4LshzOEoSo/EK2IXw7+z1RPcsPpD1mMGBuNmOcjxJ
         JbsmX7iekTdPP6lCYyd7wE0r7FvX9TLClN8NW8o885pwN+QrVsPupUg9Lzk3KiRHADmy
         HpK956iMqtDDhRwm8Ub3c/RWJJlEALezR97bf1qnzcVcqPwUz+Vz/s6Ik4KCUCIxGONv
         Mh3hsPIbVuorWSotWFlMvYNxOqMEKqYy+tmn+7VOoErRQhoG5GafIm5a2Xod1owwzDlM
         9L07wXwNonKqeRdz3lL59X6YlH5HE136GryS3NB0/7JZCdAjEZEPj6CFeUqvXX7KGIhY
         zQ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376596; x=1797981396;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=allT+cXub1u/cs4GkIfzQgRLRnEIgZOMIgSHEVosm7c=;
        b=n640oEUKuy9ELDLnw49XCNCF/mp0/fSpOIL49F25ZIMa9ZZMrfl/BK+8WARxcIMqZv
         E6BMcetxAp61qV9LiY1iRlAyOnR5CVUtgGrCvJfXaYkQOWc7wecky6X/4nJ5U3Kq3bwM
         GEH7xKpowXr7zs7+cRmJ8neZ1Ro86ifROE+wzAxZ9XM5OpIsZ5VvTl6idsF63B6hTwKn
         4AUzhCY7Iz4RYy8kIZXUds3SOKpMJqiUoGBRNcomnF0GlsZAzaYxwATlbIU963irJybr
         diRIGeIm+k8igxIEaa21nWSPYMk22O2PxDeFKuvJD6kfMTmkL2/Ly1HugSg2V7w8U8+e
         D5rg==
X-Forwarded-Encrypted: i=1; AL+hErGeSheAXD4IR6rM7unW6by8gNreqfTdkk8xA1ezaLNYhTq4tEpVlvolbaAg/a8evG2XHNVy8kWGvcE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHblNiDexO7wnxisoxyTDGYZkcKxO3anTd+ugRbN8ot9RZI4/hq
	GxYDesuuyF15jekOO4nbCdxk4MbIyLEWNjT8wn0ymp080kwqWOOpzbcFX/3b+FgRY4l/7Huxt52
	b+e7gaK3ytR482p2phjD+k0G28f/W1L7UGg==
X-Received: from pjbcx12.prod.google.com ([2002:a17:90a:fd8c:b0:3b3:f7b5:a10a])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:390e:b0:3b4:f648:c41a with SMTP id 98e67ed59e1d1-3b94603617emr773152a91.46.1797376595624;
 Tue, 15 Dec 2026 15:16:35 -0800 (PST)
Date: Tue, 15 Dec 2026 23:16:33 +0000
In-Reply-To: <20261215215406.985352-12-dmatlack@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com> <20261215215406.985352-12-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215231633.143333-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 11/20] PCI/AER: Save AER state in the saved config store
From: Priyank Rathod <rathodpriyank@google.com>
To: David Matlack <dmatlack@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	linux-pci@vger.kernel.org, liveupdate@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi David,

I looked through this along with patches 5 and 18 -- the saved register
set and OOM / truncated-cfg_size no-op behavior match the existing
save/restore path cleanly.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>
