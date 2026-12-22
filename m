Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973249;
	b=3UZoks4CQkWaccldF31vkaTx0rGMvzloR3K4XhqOVwAaDslIPtC8mIZ5u3GOaC4KDhpy
	 nmmZmUJnWy8pphmI+eASSAnnTRkWEnR7vGJVC+ziojUTGFz/Cs1KE56VSmLTgY6D9vgKX
	 Up5qEbPeRg2xPOqyt1EaZbAffmPk2oP7DEeHkmpzuD0fH/brn/sISnelfXExLEpPAAqXy
	 HrhrcYBIVGzQpc4q/He5+USdJUqjiFd6/XIm6QHTH4b0yXEae1dcnXod+v33yeOa33gY/
	 LwBas8VuVYXm4vmoJubLLAqF/VH+ir/Uf1emC3P0NjhC61cO81P+s1RY6CkGWF6NuRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4REpk4h6Ufg4JniW6wVoqIYgrK9iKHMa5gj3W6v3daM=;
	b=aAgSWyCLINwYPXKD1qLXu5IR08YQKzrNB7LnBEAJn3oQouRcVgC4j/uxAZ6XVggbfHsq
	 ElKsfh0BEJEH2IKYvP68C/QSbV+CrHIwyGvMZI52iGCOeu19cZRGJWnFlmLeSWpcvt1d0
	 Q2GD33SwRR+oHczPjGMyw+R17NsGrHeaq+9jQ/OiCVxGEtbimBXC9/KomF2XRCUhFHED/
	 GvS969Lj+u+ZPDo9M34n14WCjnD7mkMljIjK7n7uOwycGgb3YJql/nJaMwD3/+EcubJoo
	 qeikLyYhRvljb73J/w/sQi3iJSd6gaCBkGeXguqu2VdOW4mhl2uwgHooUXQMeWVa/dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Y/5afM7+";
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8559606A31A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 21:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8559606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y/5afM7+
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbd16f349aso515309a91.0
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 13:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797973248; x=1798578048; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4REpk4h6Ufg4JniW6wVoqIYgrK9iKHMa5gj3W6v3daM=;
        b=Y/5afM7+Ttu+FS0K+PrBNcU+0d43GhEGpMxnHIbpZirLy1Kdw7tI5+M8PCBe5siyrb
         w9U8pkoji8ZH0mrIY6m0uRESS/BuItv2lDsDjbKmXqY6DoUiwO81HrFVh0vh9iPaTUJl
         N0wazDL7njaMYmBN7lKB/OANKYfoY5m1XzDC4SNcWXH5443c4DQvqgsVRkk2aNzrW/lN
         l501TLN7H0y8e6SOt28Ry2XqZTHmzkxIzdykY3mZIDwiNKv/T0kxzLtuX801WQp4sqbF
         sOil+3kWqrwKJxFQ92Gh6VXcPM/cIhYHO9vrzEASHE60YU9qWFNVLuYWHrO/RC6cUzar
         pSSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797973248; x=1798578048;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4REpk4h6Ufg4JniW6wVoqIYgrK9iKHMa5gj3W6v3daM=;
        b=I6UF3p2JOYE80Uv48tV7++QFelmYxVsqtK9hlP4CihvG83jxz1qzrD+T93XaaElESE
         bsqPfePhCqaYA6JayeXlbTN5CXlkar77YlqiCvqYQ4LLD9F5IrCLAobcniKqr2e7krkd
         nIG0eJZV86p9JFNscYx6S1pINMFBPPCWdct/L3ZM+cjfVILJeDGOntPwKoCYhJD56YsW
         C6uyU+k6oIq/uWaMCU7jHAnBCANQlI9iCuNmV2S2nEG2p2lEpq+qzTUiNHbL1jufjmmm
         c6l33vLfLv3z7iBkY8hfxXha54mZnetduCGja6bT5oRsPsilzfYc6dQIAqZg8W7Y/4et
         ZvdQ==
X-Forwarded-Encrypted: i=1; AL+hErEUS7GxRnifVeSQySi7kMS4Y54g2PSG84w3g/kXagzsJwjRI6kYrvm+VxsPl0SkBTBbpy3kuEbltgg=@vger.kernel.org
X-Gm-Message-State: AB4q+uER6/tSeVTqcHG0pGaUcyGAoQ1RSQYcbHcxiMr66hgBCJy2ncaT
	vNbBUllALI0MF3/EphXi4GjbPAavw6hxnJ+HP+o6KTqa3olkhCSanTkucSJuH9jse3HzkwjvMS7
	4V3Q7uVDkfY96Cv31BGWYzY54Utl07DL1Gw==
X-Received: from pjxd14.prod.google.com ([2002:a17:90a:c24e:b0:3b4:1549:36a6])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3852:b0:3b9:c166:5ca4 with SMTP id 98e67ed59e1d1-3bbbb7b7042mr3209258a91.44.1797973247895;
 Tue, 22 Dec 2026 13:00:47 -0800 (PST)
Date: Tue, 22 Dec 2026 21:00:47 +0000
In-Reply-To: <20261222-pci_wake-v1-0-1079aef6697d@nxp.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222-pci_wake-v1-0-1079aef6697d@nxp.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222210047.533027-1-rathodpriyank@google.com>
Subject: Re: [PATCH 0/2] PCI: Fix dedicated WAKE# IRQ handling
From: Priyank Rathod <rathodpriyank@google.com>
To: Sherry Sun <sherry.sun@oss.nxp.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, Linus Walleij <linusw@kernel.org>, 
	linux-pci@vger.kernel.org, imx@lists.linux.dev, frank.li@nxp.com, 
	hongxing.zhu@nxp.com, Sherry Sun <sherry.sun@nxp.com>
Content-Type: text/plain; charset="UTF-8"

Hey Sherry,

On patch 1, pci_stop_dev() calls of_pci_remove_node() before
pci_destroy_dev() calls pci_remove_of_wake_gpio(), so gating cleanup on
if (!dn) leaks dev->wake and the wake IRQ for dynamic OF nodes; gating
on dev->wake instead also avoids clearing wakeup when setup failed.

+1 on Sashiko's findings for patch 2 -- note it also forces D3cold
ports through pci_pm_bridge_power_up_actions() ->
pci_bridge_wait_for_secondary_bus() (and suppresses direct_complete up
the hierarchy), while omitting PCI_EXP_TYPE_RC_EC.

Thanks,
Priyank
