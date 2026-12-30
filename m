Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655843;
	b=OMBSzwrf4sVpvLhFMDWZJBVBe56rXdeZ5ARBGKfrcokugXbLhNqBQYqPNcWlLSgHQ20i
	 d/4Tt4M1JyHl+jRrtIaCK3yOrei+gIX2yUu+yn8gaQAJxqnnI9JgnpatByzUeunXuuXVQ
	 RMa3xnSYmd0rZed8iFWOyFBgDF91g/kJw4QeW8q8u3zEtWJdpYDO5r0USXvEHAXrkn+SH
	 HyVtgjyZgyZHiWEck5S+andkwi7XW7VtUnS7FBJ8ajcXk9M6ayeVzrk/zOIAiUP5H/6Gv
	 ymKLj7eOIZVaNglz4x/2wT9+UVbQXhDJqkITXaRjk8H5sArS63dRIHYG6D/ItllgfkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qCJz7+dsNhY0hAV3AL/U0XHS1ui/fms/kbfDKGwmGpg=;
	b=P3AsM95zywSalm/c3GcN8MceTQKDMLHu4Oxw3gf9v3UBsE8PSoBl2eIyF+xa80e2N7G5
	 iuztDeuJvTNi20zKZsGVZ6+9hTqnazcumsEQbWK/y9pFGGwuDFAprpRQ1tNaHd6IOTFk1
	 KmbwGAEQmG+mr1POY21PjfGJBx5XtP4rAj9Y+/dkkY02Jtr7Ke0LznGx9RZz7BJsnkx1g
	 004iK+0P4FSkR0GtK/4vEbPQPx1irc8GAUIwk3XKsFEBOQC4vISVcYILb5jW+bsZ5hAMB
	 bkPZymDkHLz00OXfWZLO/uQ2mIihMTp3y1u/+hbO8SbBn81LriHlTm5fI0SqEubr+rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqJx7RR2;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B96606A68C
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 18:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1B96606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqJx7RR2
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so4703765e9.0
        for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 10:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798655841; x=1799260641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qCJz7+dsNhY0hAV3AL/U0XHS1ui/fms/kbfDKGwmGpg=;
        b=lqJx7RR23gi+h2Xe+3Av9JO9tcoyPoim+g3wiPpbfKZGb3MQNCqR0foG7MsfXBH5q+
         QeioHpFtcgZ6KkbeFpsq5QsIQyQ0p3glBVnG2/yFGaTdS5q2HfJNVq8ltV2+xNVP1TGo
         E+4ZmMiQ/vFMmktoXAilfpxQcSsVRWqpH5cHaWIgro37k3CVB/fdLay8d6WeWxmiOuBm
         EvWs7rX0JfqMFSRjMy/yM6QST/J4YyOpgKDczCR+UfA0DsvJRWyAzRS/Yad4oc2FaTG/
         iwo8m+rvn4QxFwsWoLrH/zBmgAQz5xJ1bi6HZqxqbImpaORCsudXNLB0vKS26caEQSfj
         Japg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655841; x=1799260641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qCJz7+dsNhY0hAV3AL/U0XHS1ui/fms/kbfDKGwmGpg=;
        b=Km++QpHGHICSbxGVAQEWZZOiEEqrA0E34W2Ul2Lv/4+SYM0nZ/CrTPMpdT1VvKvHG6
         aeFqRE0LQ16tfV1BrPt+fDLCBKpTXZtA0KcIOheP2J3u/L9ObNPdkKIeTMAKBOBzTlkO
         wcpN36KMq9lOoBToABs/TfKQQVYypwtaxx61KCD8c1qaK8Nkpf8K9rOVfCr6UsPYpac1
         EwVqHFl9p4BsM0Fsr3iW9Nzk2A9iIi5Y9+Spsyc6a5kJzucMdCMNrcXoQSKKd26ImZTR
         C09qPfCN73dOAnduJ8hv1ERUMZd31nj84MCidWEJRkGU9R3l0jHQ4bBQkpg7yQxJ1HAY
         amMA==
X-Gm-Message-State: AB4q+uFPwJz2qlBZDVt9FDeAlJKAsd2XySFrwxvsvp2DRJpWiDeDTsjM
	KTcC0wL7jnZsEUz1enA395Ci0rTthf97evvYEqSNkWWxaGM5InGr3VCRwOfndFba
X-Gm-Gg: AZFdTZcwBcP+7tBxPDVG8Ppx6FbQmiIwOqm7qRrgJ4PcubYVeGDhNqR6+33+LY22U2D
	FQrYn81W2bSLUNZO6cp3Fs1fnLNTheiVijHvJxBdVH6OU318c4F/c1CnW7gR1+FgTLAxyqmIpIa
	w3OOPcjQBClLqXUlY4iEtelxMgt1jJuwfG72JGOCbtDCcz5hBkNSDMq/q8tIN9U9TKiuL0MfAHJ
	fhyZyKEREVQXYF6PVDxrAzKt3szW6ay7mWplIK+ISwypE/7BGBclI+I66uaAJZfeU6rIImdr+4N
	p13hZd2+RGOiqL1XcNOuDxhDsj9Qk5aFQ5nMFPGDkDX1MGuhhdZEPOcHBZbcJjrNxuUJCUKh97x
	TZaRquiYULpBMhgLorcy20w8Y//gtfNOUg6Vbuh8C3ctVz1lR7X1+3c5ILUF/RZGoeeUnhcigoB
	mxajGGcArmvHZLk1iqsrn5jnXKOF907ogXIHY+kNAukCX3KJxz9xxCfOHZg6ndZdiY5pJylxRfa
	6r2HShwSBdrlJQKe3I7s/6FjYMwi/Qe5WJF0s+Cnc+5RdiHYq4B6c/uN2ixLkF9Q10j34gRBjsq
	zV3+c1gMA3po4mxhSk/2arSnPgebGXF46Lmm47Jc9Gew9aiQ/tUIP1xmVaBdxWziOqMLzKmGrj/
	rmdlL2kn0CZcIGXrAR6zMCA5gySNfIp/Wydu/64AYbUCCCtUTYRID3sd1RAY4ii108B4TX58OEX
	3KUHr5yVmceJvSCQ==
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bdcf8dd21dmr419540895e9.26.1798655840906;
        Wed, 30 Dec 2026 10:37:20 -0800 (PST)
Received: from fedora.tail98ccd.ts.net (p200300e12739940006e5a3585e9de5de.dip0.t-ipconnect.de. [2003:e1:2739:9400:6e5:a358:5e9d:e5de])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm550995455e9.2.2026.12.30.10.37.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:37:20 -0800 (PST)
From: Christoph Loy <loy.christoph@gmail.com>
To: bhelgaas@google.com
Cc: linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rathodpriyank@google.com,
	Christoph Loy <loy.christoph@gmail.com>
Subject: [PATCH 1/4] PCI: Don't release windows outside the reassigned hierarchy
Date: Wed, 30 Dec 2026 19:37:01 +0100
Message-ID: <20261230183704.20702-2-loy.christoph@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230183704.20702-1-loy.christoph@gmail.com>
References: <20261222111803.35010-1-loy.christoph@gmail.com>
 <20261230183704.20702-1-loy.christoph@gmail.com>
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

pci_prepare_next_assign_round() releases bridge windows so a failed
resource assignment can be retried with a larger window.  It selected
the window on fail_res->dev->bus unconditionally.

For pci_assign_unassigned_bridge_resources(), the next round only
reassigns resources below the bridge being assigned.  If the bridge's
own window fails to fit in its parent bus, fail_res->dev is the bridge
itself, so the current code releases the parent bridge's window with
whole_subtree.  That also disables unrelated sibling subtrees below
the parent bridge, which the next round never reassigns.

Pass the root bus of the hierarchy that will be reassigned (the bus
for pci_assign_unassigned_root_bus_resources(), and
bridge->subordinate for pci_assign_unassigned_bridge_resources()) to
pci_prepare_next_assign_round() and skip releasing bridge windows on
buses outside that hierarchy.

This is a prerequisite for assigning the bridge's own windows from
acpiphp_native_scan_bridge(); without it, a failure to fit a
non-hotplug bridge's window in its parent could tear down sibling
subtrees.

Signed-off-by: Christoph Loy <loy.christoph@gmail.com>
---
 drivers/pci/setup-bus.c | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index e9b6fe8ee52..33cf2629a6b 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -2184,9 +2184,19 @@ pci_root_bus_distribute_available_resources(struct pci_bus *bus,
 	}
 }
 
+static bool pci_bus_is_within(struct pci_bus *bus, struct pci_bus *root)
+{
+	for (; bus; bus = bus->parent) {
+		if (bus == root)
+			return true;
+	}
+	return false;
+}
+
 static void pci_prepare_next_assign_round(struct list_head *fail_head,
 					  int tried_times,
-					  enum release_type rel_type)
+					  enum release_type rel_type,
+					  struct pci_bus *assign_root)
 {
 	struct pci_dev_resource *fail_res;
 
@@ -2200,6 +2210,16 @@ static void pci_prepare_next_assign_round(struct list_head *fail_head,
 		struct pci_bus *bus = fail_res->dev->bus;
 		struct resource *b_win;
 
+		/*
+		 * Do not release bridge windows outside the hierarchy that
+		 * the next round will reassign.  For example, if a bridge's
+		 * own window fails to fit in its parent bus, releasing the
+		 * parent bridge's window would also disable unrelated sibling
+		 * subtrees, and the next round would not restore them.
+		 */
+		if (!pci_bus_is_within(bus, assign_root))
+			continue;
+
 		b_win = pbus_select_window_for_type(bus, fail_res->flags);
 		if (!b_win)
 			continue;
@@ -2281,7 +2301,8 @@ void pci_assign_unassigned_root_bus_resources(struct pci_bus *bus)
 		if (tried_times + 1 > 2)
 			rel_type = whole_subtree;
 
-		pci_prepare_next_assign_round(&fail_head, tried_times, rel_type);
+		pci_prepare_next_assign_round(&fail_head, tried_times, rel_type,
+					      bus);
 	}
 
 	pci_bus_dump_resources(bus);
@@ -2334,7 +2355,7 @@ static void pci_bridge_size_and_assign_resources(struct pci_dev *bridge)
 		}
 
 		pci_prepare_next_assign_round(&fail_head, tried_times,
-					      whole_subtree);
+					      whole_subtree, parent);
 	}
 }
 
-- 
2.56.1

