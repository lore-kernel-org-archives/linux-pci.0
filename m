Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404296;
	b=ASJ9byS30uw1fqbPZfZjqmsGGMEZKWbK1xX7/POuMYSZ8uN23m10lkzJw0Bk2lcLSpVV
	 UmHTE0YQIrMmXwJvXvHaaHJ13q1+z78N7lIyAvt8vX/8jHE3/bsNVyw79Ex8GaBVvtNZd
	 d4IxeOMhQk/utVmN9/B/PPdL8XuYO+82SWKzCmvmYqPH7cCr4bSup0Hhf6HW1ME0sg5S6
	 4MqD4NYj55l5lmh97hg6o1GFnguIJx9UU2mTMTqh3wQtvGEjVcmXZIWIxfugiX/IPOZa1
	 dm5y3Zf9DUbP/Bpna+uJzIiTdl3KXk2IBYEEXIyja5/+uJNEXjfvgB4aG4+Dvs/uWPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404296;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8xmazcJr0S72l9ORksTcZknEoURR5hMiVYQZwHVnA4o=;
	b=rXaSe+wpY+yXFk+Bof6a5n1R9tVfiuL5A0rtjRIGuL7yVenfSyMFnf7hXGyvwwFFZuHc
	 +KrhAOYB494ZB8KG8Y+Bus2gVI3I3bUFPcxm8nGtMeiAGXsvTZ7afZ/8QPVRxISItq2Uw
	 mO6Pq8dk4ScXbUxZX/k4T9vWtYQ8D+XTCxLFsTVMR/VufCvQ6jH58k9nSufGoYebHqjbz
	 7ERML2R0//Zo/VZ9EVAOVaWUviTena3/l+0b07dqsku1+nYSrcOk1fVk+wjuBxZen3I+7
	 quTo/MuQDssdO7GvqlNCaEB+cRML89NfMOBF8tqDrD2g4F2GDMJueLt9XpXeP/+BTOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4eKf2QL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09A5606A332
	for <linux-pci@vger.kernel.org>; Fri,  4 Dec 2026 17:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4eKf2QL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 170CC1F0093B;
	Fri,  4 Dec 2026 17:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404296;
	bh=8xmazcJr0S72l9ORksTcZknEoURR5hMiVYQZwHVnA4o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B4eKf2QL/oznNOfjllHNRebIcXgz6iCuCoBaItM5ZIBDHDBk1JrG15t768uhO922w
	 7Z/H2vIxezYJdTJvgltRwaWkHymXdg2tS3ornpeKNJC7rzxc4sLJpRj/NKHpgPLVOQ
	 4Ur9grb93LZ+Y9BMC5QTWosLidESTrflcuCdK/TIQthlRqx7eLNEMQJh2KEE6zd78W
	 kzB8dh9KRQNrziJv5aKD/ePNeN2v4owavKhsz7CSR5YI6Ue7DXdREaZnsvUgwkumx6
	 DYfipBvIzz29K57vVvVrIbORD4P+sU5xYicximXKp2UCMbSv7FTCPfPv+Ssk+KHaCz
	 XJ6jLBHk3ZX8w==
Message-ID: <sashiko-outbox-250274@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] PCI/MSI: Allow opt-in domain teardown for pSeries
 RTAS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Narayana Murty N" <nnmlinux@linux.ibm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261204164141.20530-4-nnmlinux@linux.ibm.com>
References: <20261204164141.20530-4-nnmlinux@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 17:11:35 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("PCI/MSI: Allow opt-in teardown of per-device MSI dom..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204164141.2053=
0-4-nnmlinux@linux.ibm.com
