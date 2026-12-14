Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273034;
	b=G7AMDANM1DvUIpCS4KNXMAqx3aixYOy8c0CfVi0kCs42yrosIrz2jl+swcdh08VB70AI
	 0eU65QnK08HeIZw9t2WTOTiGnWAttwjsUtrMgSAxSVF8SQDJyQgFqoW220AoEmU7CH/Pp
	 mGeYQTsJ1z85KBf5rhcXOZ42aK3uSxYv1qDPvXNZQ7SqvGmd+h2FPFyPFkpE3H+Ucuxgw
	 I6NseDQ/EjvzjpGJt/is27qLADAOO31B29/V3EKsVsyjhB+tgxYsKOxxAFV8Wr0IM+ccL
	 WAwU8e7b1jjx3vo0bVJ9AXIVlhylgcXNDtKP8262275LR7Qn4URFFL+Oqt60KL41pYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jFwuyY3q8KqsoKfYJFNrYE3mj0XM5Zbnl7D2vQ8b/Ck=;
	b=JjHvvwBCE4oXBcDV/m/n2xWnu/xZjpeTm16f1fN9iTCIHr0R0YMZKuO71Lh3OUINFFw+
	 8U4HYgaywOYYLlAWATExqCBE7DHZVEhGCLisWTrrWhKrmX9hLV4WRMcaxES8/ESPNn34f
	 RvErGwCQ6DlqC3j3crtkygiLXA6xvECHizbP2UfMpa/sCz0cGTF0VCWQHWKfwVevEi5gf
	 Wz/L/grfz8LNBo1ANcrdasoM+rP2uP2e9xcso6yDRDVPGnlzMIwj92R/NVG4k7sQoLb2O
	 NTqILEhpq8RZ1l0RNzXUSzGxIVIZP4w7s/AxBq7T8lRH81IEmCE2PtgxkpJgHX8GPTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pfZq16Ha;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9485460A5BFE
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 18:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9485460A5BFE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pfZq16Ha
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71d1eef25easo181777eaf.2
        for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 10:30:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273032; x=1797877832; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jFwuyY3q8KqsoKfYJFNrYE3mj0XM5Zbnl7D2vQ8b/Ck=;
        b=pfZq16HaecNQHVqvCCYnU7nw61CpXYX7dLoQZGolEj3kdYMo+K/SKA/lEfwVcvKJD7
         aVuhc8RqhouoheN2GlfUkG8JbVMu76erZOUFEmSm5KjghPqs22TAiXxXz+aTTYaQGdID
         YNSu5DGRKilxlLX8PSw0oQ+6HWRI/u5LvHlYdZ6Yol8nu956gqfLva6WFX4agVO8tjg2
         7SMMbjOlPt9mk6uACzREVXDW4Tw7qYasnbqIpLR7UgpP+CZXdqsTLtG9+4+gB232WFje
         CveqIbTqy2Egbssh1HwvztmU8ue/Ru7RGu2i4zz+WqJYg/8xwBoAwb71kBcBXOm0sXIx
         Ht0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273032; x=1797877832;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jFwuyY3q8KqsoKfYJFNrYE3mj0XM5Zbnl7D2vQ8b/Ck=;
        b=RrEaUVIvjQ6vKZ792IOqUXS327/+5HzN5q/aCYgUKlzLM03pcNWJh7OjDiKh5Ty1Hs
         bkcfw9GpAhfKzC4Ievoodlx7iUxW23/yQssvu4Sw9UYLuy1LYF6RAqZpPU9vhRTbaRJ+
         +reBMBK76S+qFFsP/tFFGPaEeC9R6IHUtvmD5bgR/p3ks/TRnZMIZM26W7DtPLwYn24h
         rllQpG1c9IZzBe7qm/E4hB86wRP+hRQdEZUB+zC45WqDDANrB00tLN9rUJvfAsx1MoFv
         Wmza5rs/Bc/HDJfzALICO3jOCc1/lEILUQVQehIIC+QZyS9W/JJdJwefOfoWKKV1pvoy
         P31A==
X-Forwarded-Encrypted: i=1; AL+hErHum3er99G40REITMNIKR7WWJfiYJFD3zWwvrzzGbKNBFM24b6ymgL2kzjR3eFDyqNPLhr3rgZgNWA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8B4i0hKNIAb6I/URN4eEbDVCcAqi7ZDC/OTwK8ySJrr7hamydQ
	yjaUiCWJf7Ys+Uv+DjFbqjxWnNnokzGA0V5vJUHxfiC5p0V8IacXdOEP9ThMgX7sAM1x1yurX1H
	4YG9waS3yqibptw==
X-Received: from jaav5-n2.prod.google.com ([2002:a05:6639:1c5:20b0:622:97d:f535])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:2d0c:b0:71b:e442:ad56 with SMTP id 006d021491bc7-71c623b4655mr6095754eaf.55.1797273032232;
 Mon, 14 Dec 2026 10:30:32 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:32 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-14-dmatlack@google.com>
Subject: [PATCH v2 13/18] selftests/liveupdate: pci: Add a test with an
 endpoint on the root bus
From: David Matlack <dmatlack@google.com>
To: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	liveupdate@lists.linux.dev
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jordan Richards <jordanrichards@google.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a PCI Live Update test that preserves an endpoint on the root bus,
i.e. with no bridges above it, next to a control endpoint on the root
bus.

QEMU reserves the routing IDs of IGB's VFs (offset 0x80, stride 2) on
the same bus as the IGB itself, so the two endpoints are placed at
devices 2 and 4 to keep their VFs' routing IDs from overlapping.

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../selftests/liveupdate/pci/root_bus.vmtest.sh     | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh b/tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh
new file mode 100644
index 000000000000..ed6e3ff14b5c
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Preserve an endpoint on the root bus, i.e. with no bridges above it.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+# QEMU reserves the routing IDs of IGB's VFs (offset 0x80, stride 2) on the same
+# bus, i.e. devices 18-19 for the IGB at device 2 and 20-21 for device 4.
+pci_vmtest_add_igb igb1 pcie.0 0x2
+pci_vmtest_add_igb igb2 pcie.0 0x4
+
+pci_vmtest_preserve_endpoint 0000:00:02.0
+pci_vmtest_bind_control_endpoint 0000:00:04.0
-- 
2.56.1.987.g2ec0ab4260-goog

