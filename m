Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971178;
	b=P5HtKF5d8ND3DMxmBfSLqKqjAG+p1zdoyrlE7cfgdiYFnmxqexTyronCzbsYy7O4N/kj
	 qCjT0tJ5YItAHI8mDmkM7WnpsD1POTMPxlVLZhhWcZuiVV4sF+CvP3533gsWCzlaHmZz1
	 4mVZdJr9SAl9qlc8ZSK5wS4piJz6NDZxwPK/mxOoXoox5KeH/92GVzoZoD56q7cpKdV1h
	 WPp/07lLX9a4NmXWwH/o+eOtN9UUTyimMpaiYrOLzP44OlPdjRNN5+G+7oGeb96CJQI50
	 CCV6obNvpkIWG/JHld48I9RxgqMbMssj+jQyaPRJcF5dNNSSuFQYtQaQpCqZrNIYu5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Jh9V10KFbRSZHLVNP+w2eg7M3n2/F69D2D1bcot+62M=;
	b=P+BgRG3lAw4V3StBSGmzK6zTDCy6ovDDTKpM/wdTa65Ev8oOeE2us5lMPd9id3IFO+iN
	 1YDpUp9/9QZK8tCkqIKSUNCDhNKIrmlQH+XHyOuz1nrX1V6giBuujUN9evvr+eQqBHxzH
	 3RkDOnxuPCpsoSHTMp1JxWq3ttYFYxO1fjYzCJp0WZVj9H0tNRGcApASj+zEn9EsuCTST
	 XSOWrnDRoMaBo6ImY5o8dhD4bNG2LkKxDnx2H2bUqJhKwpv076aoACdXUHPqRCc44ni87
	 eJn+x4a9+56+easEeABPkozMGApOxeyEl9ZxRTgSX0MMlz/pOm84l71wxcwPzs/XASg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AwleeQPt;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9E4606A336
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 20:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B9E4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AwleeQPt
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso1070609a91.2
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 12:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797971178; x=1798575978; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jh9V10KFbRSZHLVNP+w2eg7M3n2/F69D2D1bcot+62M=;
        b=AwleeQPtnE6+BJ6nrWfXiJLNndekw5K9XYBR0g/GyJHZ+ZJA8//fR1sDKFBF2ZhkG0
         Ux/dZXIvkPZzBqNHO+/mNIA3x4IYHOogO35nuW7f1dPmv7fA1sdDB2BeUBi+bLITa2FC
         maBPT/nFkvxp8ovpx9lCv6bnOluOfh/zUAln7TkkyTyVZJqgEewEMexNuceJFk92gdNe
         5p5RMRrLFbyxOBkXZhwY93yGjPPJKtfKtY9n3CURrESvNb9M7XU91ye4HufZ17WBxEve
         6gRRBYMjRWgvb/YoXmTid/fMGy8iNF5o/8aH5uNxPueBauXDd7koULNEP1VaCthEf1Sr
         5PbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971178; x=1798575978;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jh9V10KFbRSZHLVNP+w2eg7M3n2/F69D2D1bcot+62M=;
        b=lpABymje1Jv2BrmLJhupYv6ca16YFwQEhkJ42oHWFonghgoRHRNS8UO6oTIZ+T3Ll8
         63WbSowUqVD9xeWhc2tWvvwsAhFtPXhTAQcA4dhF/BCdqxywvH3T4XF+MX+TZRT0Gntz
         lGdvfhLrZb1oY6gvM1YE6n88qUsKEbkYb4PUuqMA55Bsf2+AYsWpiCOr+eoTvj3xjelV
         RZUg1CniTSu2IKPjp1jJPmTKvCi5CV8tq+1wDNg4l9oFUni0ThtU7DN3SXOh3RWy6Rjw
         7r3iFImyXwgrcKwWnbSg8bLjWEgV4r26NTQN6TjfXK49/0ndGJ1j3LYGHI1Jv6GB2uZf
         FIrA==
X-Forwarded-Encrypted: i=1; AL+hErFlQSIp30f9PUgWlKBnlIsCR8io9gwlKMbEaE2Ur9SCQdQRRIY4fHfXd0TGYIsXxNITKrS5/oBmwdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcy32S1y3te4smIfplK4jMxf2rtGVeWA9MOLW3CLq61CM2iCeB
	EtGlUYIbtEsqoOYOxqMu+gRAgEQ45KE8A8JWTaYKbNim5C7a9n8cGChVpzI/8ywEAO2CwCIZiZF
	mIuU8/qjlaEkgDqh0RE1gRC+SFDTWSWLHyg==
X-Received: from pjzg8.prod.google.com ([2002:a17:90a:e588:b0:3b4:2475:1d41])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4b8b:b0:3b3:a1fc:136e with SMTP id 98e67ed59e1d1-3bbbb6bcf86mr2825237a91.58.1797971177645;
 Tue, 22 Dec 2026 12:26:17 -0800 (PST)
Date: Tue, 22 Dec 2026 20:26:17 +0000
In-Reply-To: <20261221221534.54405-1-evanfengff@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221221534.54405-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222202617.474383-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI: Keep the size found in a bridge memory window as
 optional size
From: Priyank Rathod <rathodpriyank@google.com>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Yifan,

+1 to Ilpo and Sashiko here.

When size0 == 0 and add_size fails to fit in the parent,
__assign_resources_sorted() also treats b_res in local_fail_head as a
required failure (!pci_resource_is_optional()), releasing assigned
sibling resources and wiping b_res->flags via reset_resource(). Also,
adjust_bridge_window() drops res from add_list when any available > 0
space is assigned, and checking b_res->start skips valid windows
starting at 0.

Thanks,
Priyank
