Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238031;
	b=P92XAkCD5nzWLDJtNoobAeqcq93hKEeSsE28UsuRiwCbBFWhlvamGpDFWkf577oqYjym
	 AOu32GCsGKnvj1iwMCNvJPDzB+gurgJl2uuqnSc8k9C8+Y2HGICLcKa7+c1t7cbEf+oLV
	 PTAXbAaSdBNN0vRgj4vHflwPanUBQWjOn2+H9r8QILPaMM/ZOomKqfKrZ2eGfLDh2yoPU
	 dCTTsjKg0eWzKb4yrDIag4Y4Gw6f2JpQTuRpQiYmkbCWWAg4/N5jeWFexMb9q1ApBkB/3
	 E7Bw00H8Dss83Y6o9EbG/M2Pfx7ptTdn4Fy7NLWOLoSk71b/zCaeV1JMYVAopJavJpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238031;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=dw1oQDH8EG2TDfF64sZKmlatp7Hy8gqNYjnGXicphAA=;
	b=AKgup55otVfoyiSyKDhTj+KRmNcrcnh3X0n7vq3LCYcV7h/adC3LfmLx0xbxmZC8Kf73
	 DVIpd0qAX3WigbVZ6/RzB54JUGe50+kvSVSPGVBjx6b01vnrndH2NkMB0aSb4+xsTN+qp
	 FJsED3R6fADeuI1glscU5Js9KSC/6tETxiYXcjm84EWtyNXb6A5Iqaf18DtbFGvZtKnwO
	 0JOyCfJUlSBuTwIqpuG5h4tqYxzi4smCUrFNsT8DqKpfEmhAX8jHS4Bu3wcNXwuiHkAeT
	 bGkVD6ROnzWoh13EUNQQDy98v+Lp6lXv8oKFcWY7OxRkwRD1eNJxIqboYrmZXTzvQHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iuAM1TWM;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942A1606A681
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 19:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 942A1606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iuAM1TWM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796238030;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=dw1oQDH8EG2TDfF64sZKmlatp7Hy8gqNYjnGXicphAA=;
	b=iuAM1TWM3pQlGfEUljmfTNonZDL8g7ntM6FP44t/GHbGqRV4H2xaxjDr5BGf7E5EMBgAPo
	Q18hA4hO4/wupjPNOpooLtTufA73TmfLjTq/YGr8lv5qj+1PRR8Bpj+1fvdY0yEnLzbfmG
	WNwh41ZVJVYb7Lxbq57PSC9isgRo2cQ=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-482-bnmQtWwhOkeyR1rnlwq0AQ-1; Wed,
 2 Dec 2026 19:00:25 +0000
X-MC-Unique: bnmQtWwhOkeyR1rnlwq0AQ-1
X-Mimecast-MFC-AGG-ID: bnmQtWwhOkeyR1rnlwq0AQ_1796238022
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 5B9DD19792D5;
	Wed,  2 Dec 2026 19:00:22 +0000 (UTC)
Received: from llong-thinkpadp16vgen1.rmtusnh.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 99B787DE;
	Wed,  2 Dec 2026 19:00:20 +0000 (UTC)
From: Waiman Long <longman@redhat.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thomas Gleixner <tglx@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Jinhui Guo <guojinhui.liam@bytedance.com>,
	Waiman Long <longman@redhat.com>
Subject: [PATCH RESEND v4 0/2] PCI: Suppress lockdep warning & make pci_call_probe() more efficient
Date: Wed,  2 Dec 2026 14:00:05 -0500
Message-ID: <20261202190007.1852337-1-longman@redhat.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

Patch 1 suppress the false positive lockdep warning when there is a
nested pci_call_probe() call. Patch 2 makes pci_call_probe() more
efficient when the current has been affined to the right node already.

Waiman Long (2):
  PCI: Suppress false positive lockdep warning in pci_call_probe()
  PCI: Call local_pci_probe() directly in pci_call_probe() if affined to
    the right node

 drivers/pci/pci-driver.c | 40 +++++++++++++++++++++++++++++++++-------
 1 file changed, 33 insertions(+), 7 deletions(-)

-- 
2.56.1

