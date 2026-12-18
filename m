Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616578;
	b=JE6gL5v/lSncRuWcKB00wBn7cS2QfzDcWxITdQe7mzx6X7VU4amJdrwIBDwOWz9U1vpp
	 2plch6t7S1BSpGPUn/j9U2C7O0E8KHrSTugoELTMm48XRFhwRm28Z5yUwIdH6qu7+pZwf
	 P6w2xJzjvoC/KAii/dVMSExwVGauiUNGt9RCUl7j30SlNCzDg6yiDo7mHK7hDDuLR0cG3
	 TBgjP+OEtXAI/XaBf4XpfyyaXNq9IcEiHSCZc+6mrAEUc1NIjjXFEdSOONG4pIyJ0umB6
	 v2ueG8UpIrIE5d+6kI4XhbYsXFrNqiLPhVI9Wtkk01/me0fuBLj4kp0fQ3cHDwCdoxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=CW+kpdxq35/iEjZnk8NAjoHa1qOJZQq4BS0ogpNc0jo=;
	b=20INFz0vc3vEyCb5w3NHulm0TBcz5cBOhP8oVD5vLwHrwylvMNHyjo+SaYUt7PjYGG6o
	 tCsnGQA0cvIJu7KdqZwuBWgx2moXtS5NckUv+1D+FbFcOqlTySfhqo2iHXyoqkT9E6IX3
	 uZ996eTvmSTsLaMBTIttivtQgvaACU5jy4XqVGdlDRJKYCiw57Yyyx1wzeb2GBIL7d6Wd
	 XSygfQx5wiHMaAiKvxkrh00dXQPJB2fg//hpi1CGKMliPWiDY6i9wavge6s66RoRQ0s76
	 Re97uSAV2e1iJmF3QS4BGG2GF5a5ZvFWspSz38Czq2oby91s2+oVyKZgdbhGwW4muCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="egya/hID";
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A9FD606A32D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 17:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A9FD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=egya/hID
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f23cefc9deso286072b3a.0
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 09:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797616577; x=1798221377; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CW+kpdxq35/iEjZnk8NAjoHa1qOJZQq4BS0ogpNc0jo=;
        b=egya/hIDo8Oz6urf6li3KL0Gh1z21HOcG/kM64MQIk5m3/dtQASKQzYRhvMmHKxY7R
         DqYjPJsmQC2Q9yJYBg7Ns0KB/NOO/bDRILrDhzYvLB4FpARPDWxtHQdUzCsCgtHsgQu0
         6A47GtvfrB+Un1p469JiwYICfRJRcoJyJwzpF+ocmSfEjB9przR5Wv5HpAmNILxUS30E
         +gQi25pTxOUBIfJMYetGsu6LViMGCfvd1tVIrLHggoK2OWbxUb35v9vSwfMcqyniJAKs
         hEX/w4NHHGf71vWSw6fhCc7M+VXJ1xNeNxMUXYC29G2fOStdiYdoRgJPmzik2DQe7w0H
         /t3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616577; x=1798221377;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CW+kpdxq35/iEjZnk8NAjoHa1qOJZQq4BS0ogpNc0jo=;
        b=ZFOnZtME+5itje06ceVt4wzX7iJwse7RTIT6NZ8jbsnCYRP29IdQujm1RVG8Fp/6l2
         zkyIM99twCUSAnSQKM0GTkwuTiXkS90kiws/N50V9h8Cx8mcAxXWYWPtpELsY63Wr/Ut
         o/Ouraf3pda3TknEDKi+tytvaA1YFwJD0zmVnkpEwMZSIEZWasG0LqEU9vGDMeJbzgZN
         IDrLDGWTxalsHpP//idwQLzN8kMm7CnOl+KUmOEQFLmmkTy9cmZH8HPJAc1cr72kXwkD
         B1LcI8noJDJCHSMh7quG/GggtVhyTuamvR6P1fQXTD03mTt9FKqLSKKjq86aFgfGM5CJ
         N3DA==
X-Forwarded-Encrypted: i=1; AL+hErFv8sH7yO2HVbJpck0+1PpTzuw/B1JEM7dVLGI7XPsxQFkYI+kpDwnD1Dit214mbtJ6mWJIypbmXAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDKw/fP6Xvc9hQu/q6jOVlu91jHpktD9xHSGNG8qJJDsbudtPC
	IymzVb7/ijfy7FeqIYisscbs6zKWzimr17PiFxEGpuaNwBVMCE530CRp5fiMB74YSBZWs8gbRRH
	G4kcDRemOi+Z9EIiFMp5SE/u33pyHAbCqRA==
X-Received: from pfnu22.prod.google.com ([2002:aa7:8496:0:b0:8e0:9cce:d05d])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:a29:b0:8e1:9416:8b2e with SMTP id d2e1a72fcca58-8f2406fa63bmr479663b3a.5.1797616577376;
 Fri, 18 Dec 2026 09:56:17 -0800 (PST)
Date: Fri, 18 Dec 2026 17:56:16 +0000
In-Reply-To: <20261217195004.1541-1-ilpo.jarvinen@linux.intel.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217195004.1541-1-ilpo.jarvinen@linux.intel.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218175616.1885810-1-rathodpriyank@google.com>
Subject: Re: [PATCH 1/1] PCI: Fix too low head alignment due to remainder leftover
From: Priyank Rathod <rathodpriyank@google.com>
To: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Ilpo,

On Thu, 17 Dec 2026 21:50:03 +0200, Ilpo J=C3=A4rvinen wrote:
> The remainder cannot be used to fill gaps smaller than its own
> alignment. Therefore, zero the leftover when head_align has reached the
> alignment of the current order.

Looks good to me. Zeroing remainder once head_align reaches align1 stops
leftover >=3D align1 resources from incorrectly pulling head_align down to
1M in later iterations, while keeping valid leftovers when head_align >
align1.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
