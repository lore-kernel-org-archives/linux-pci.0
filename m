Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618469;
	b=ioe9gA1Ff+fIZHKMnHUFzTq2LTblIl20si3AIziD/1xhMpX/M3LeSboAnN3ltxT657kO
	 DhT7TPoy8Dfc8QcBLETiTyxneaxmjR7raxbWsNK9+WekLkZ6ZW8WdPISjbw+hR3nuIC/A
	 JnQSrf8svt08Pbsr6l9GQBx5vgAsHgedlmBwpcoDGg4UoRAyzIfBia3701vM+xWvS89uG
	 1xXTpodChuiBhV21kpxkLN0yYrFlsaj4TOAlFbEk0XYwm8izf0r5VVM1T8b38ntfOKaK5
	 bjZKKpbKJHhiocFkpwnG/l/jKvAD5iz7TgMNiyOw92+NxV//2eBziO5olC6VG6aEoEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=TY05vKnk2UyE/OzfSqxwQFEBzIUy8J9l4Oq6w2Quzgc=;
	b=EJvP/LJsn8pek/3zzHwpmkhDMp5dr2A8gBi1lmv8GtVQU4b28+XDk2qIBdC2i2CqslPM
	 /Ep5XLHl0HnpfwoSkZo7zy9bptERrenFkB09m2XMInruJ5X/s6Am5TTbgPZYynm9KUXmF
	 k4tuAGvrRGINadp+26SGvYS//Nr0Jj42tuwXyCSAo5X/ZgOnulzVqzt43H8u57VVAGwhn
	 9mBHJtrJQDv7QYDyPkPd+3fX+BoUUqI2RPkxUQmKM3SxaLK4h37KyLZHR0M9X/y63DPue
	 P7OAr9/oNAXQQkmvU+CAD3/hfLwvisSU2V/C/rqdfeaAqLnc5zydqwq6S3pVwlfdyfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gMBBXGmE;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C37606A332
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 18:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C37606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gMBBXGmE
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b95f6de924so2393330a91.0
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 10:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797618468; x=1798223268; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TY05vKnk2UyE/OzfSqxwQFEBzIUy8J9l4Oq6w2Quzgc=;
        b=gMBBXGmE92mlWebLPpnKnxDqJAeTTQQi55zgCtDbsFPqOFF/uPLFpDQh/yceBSz6xl
         HpxOzt7iYUuJPqqwXCTaPFITG5UjqtG10SScF9BVYAbD8jsmgdGtfVs+Qof7B+LT3Pz3
         zRex52IcTEwyhdowjo5tqwwvmtr60vGRtTJX4UD/TalTnGum9mu3PGu3e+mcb/6yJNvG
         61RrKF/kdsdNROpvR6bwfyFxhEn/75M0LVVIuQCpXE1MhTfSZ1Hra6BIwfai7OYoxpam
         JPdu8hrk+QM+copGv+UeQl3Jwhhu+4J6ZHkG2DMP/flqonu7pEIzYwpMQ849rlHqV3Ve
         qxUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618468; x=1798223268;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TY05vKnk2UyE/OzfSqxwQFEBzIUy8J9l4Oq6w2Quzgc=;
        b=lKa3jYSrPJbP602gBA8oKHYa+pcbLiOBCbTo6MCeYZ/9I/jLEDXieBzq0wrAEifGPP
         R6EG53YNAlGZeaPfv3qdHJh4HZd88BVvbbsIl6ZDZeaQe2hrNWOWCXb7ENnoLf3rKLA4
         cnwI1uD4Ek36zegxuzhGYLoKp0olEQN5MTKaq1+ZouhqrcIix2Y8zQTG2i03gozdNJkI
         Tt81lVD1MKCqJ5mIlvYw4XbeacqF1JoWr7weWY1CHN9XHcgFKbsGMPTVL0eD8aULk9CB
         pSE2/l7V/Wiaxsq4QyMPe114Q42N5E5l6tevBGqgaNGnTv3HoaSZJLodXdZvR1nsycp6
         hBpw==
X-Forwarded-Encrypted: i=1; AL+hErHjMpx30o3+NDenfb+TqsquK1k/734zbU6fNgBAfTX/EUESb3WgHnLIUSmTJyC4MCAZbcjOFna1MQ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJOyoVzjxubh2zbVBEBEuLHYv1BTPgNJ/iNGHtxzsbkEDbrJu2
	NcQa68t18SaDh65m/18278oYn7osB3hR82mXfhZbLJlt/drhG1+RD89rGcbChjito7z9x+176mb
	3vSh34DtBWTtxUwfRNaE+pC55w6fUBQYdng==
X-Received: from pjgw19.prod.google.com ([2002:a17:90a:4613:b0:3b5:ce85:7e6c])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4a8b:b0:3ac:7556:8ee6 with SMTP id 98e67ed59e1d1-3b98f6733bdmr2839831a91.16.1797618467917;
 Fri, 18 Dec 2026 10:27:47 -0800 (PST)
Date: Fri, 18 Dec 2026 18:27:47 +0000
In-Reply-To: <20261218145747.13760-1-s921975628@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218145747.13760-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218182747.2253251-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI: j721e: Fix runtime PM usage counter underflow in ctrl_init
From: Priyank Rathod <rathodpriyank@google.com>
To: Yiwei Lin <s921975628@gmail.com>
Cc: Vignesh Raghavendra <vigneshr@ti.com>, Siddharth Vadapalli <s-vadapalli@ti.com>, Aksh Garg <a-garg7@ti.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, linux-omap@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hey Yiwei,

FYI, this looks like it's already covered by Hans Zhang's patch[1], which
also switches pm_runtime_get_sync() over to pm_runtime_resume_and_get().

[1] https://patch.msgid.link/20261210101806.1932694-1-18255117159@163.com

Thanks,
Priyank
