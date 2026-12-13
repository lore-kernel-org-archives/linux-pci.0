Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176016;
	b=lSZS3F/NmUnc2Myac+jpJ/FhZ+LYWrJqGnXOSnfmV/hDvajXSmeLVWvg7uVmiAZZhwZG
	 Kbp8Bn+xRScw3tIjjBOetkuD7ItsGbeMExWyWZPniCKXfyvmgc1oeL/tP9jhJMDKjps9d
	 U2seIcy25ucBsEkpYj837xI5Ddt7GFcSMnZo8LabESQFUNZOwuxXWeoAsI8jMcdi6aKL5
	 4iVkWfsoo+IoyyFHiquPDCc32ps215U2rIqmdCNaSbRykM8QYnD9YhitvEWI0MjG7bE8W
	 WRV8cyIENqQNvEfLFihSAQHVod1cgTcCH4WcdZoRSaAxlHPGX3cE73ubq6ztDHGyZOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176016;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=mIegH19pVshOd6K/t7pPwXPd+OrmCJGlddFg1XEBDGg=;
	b=U6iw1Zc2D2648b1exarOHP7MRk6O/DxNi9Zy79uS64RcLhGuEUMq7sUiqtXUhTqWxtQE
	 iHFJ1RbS/R7TsHnBd1svmVoE9NBLZ+XTD+TJ197p3hkVCqlQOqttMjg1gfPT1BP86bcRT
	 8gAESuDzjnCXZRyA2z/DKGQVXSPQcuY8bafJGagfd2YHAMvg2dx/srVKsApEqnt+xoXKH
	 DgUkirjlHGgjN0CVObMxCk6exS/RknWmWRYIdhaC4ZCtGRdXyhjz310njeYZ2shGj+bWK
	 B+LSgk66McKJ8UhoCUlCXlwHufFyiiskIa5yMnjCLy3neNjHs225I78TSLs1IveEf1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMwivaaR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BC4606A31D;
	Sun, 13 Dec 2026 15:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMwivaaR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97F531F01562;
	Sun, 13 Dec 2026 15:33:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797176016;
	bh=mIegH19pVshOd6K/t7pPwXPd+OrmCJGlddFg1XEBDGg=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To;
	b=mMwivaaRCs0PDPAZUzXJuuDfp10vw1egeNZMsHLNNB1c1X/8qP+lVhSVyahBOSLin
	 ZM07BoQpRaqUr3OBo08Plgy603zL6IxjmUFDKzO4KytrELvihV7TurNwTVBpUHX52U
	 vz8uVk45EacrxsIH6KEjpZlVrm/3wnunwpNpjSkaYfIEc6EAWf50bGo1dP2z7gurHz
	 q3mKG4E+rWv6z8An3wKdiuS1jdmeHvtXEYlhAgUASDkEVdE3EPnbSL5w7WSXiR1giI
	 hIZjHKNhuhW+VlFRKfyY7xvZHKOwE+tJykniRwiNozXYmh9SAFQUqO9MZtB8xs26xe
	 RaTZJsm8DIWmg==
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 10:33:33 -0500
Message-Id: <DNJPQ74VOIOM.3VGBB69O3MLUS@kernel.org>
Cc: "David Matlack" <dmatlack@google.com>, <kexec@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <linux-riscv@lists.infradead.org>, "Albert Ou"
 <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, "Alex
 Williamson" <alex@shazbot.org>, "Bjorn Helgaas" <bhelgaas@google.com>,
 "Jacob Pan" <jacob.pan@linux.microsoft.com>, "Jason Gunthorpe"
 <jgg@nvidia.com>, "Josh Hilke" <jrhilke@google.com>, "Lukas Wunner"
 <lukas@wunner.de>, "Mike Rapoport" <rppt@kernel.org>, "Palmer Dabbelt"
 <palmer@dabbelt.com>, "Parav Pandit" <parav@nvidia.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Paul Walmsley" <pjw@kernel.org>, "Pranjal
 Shrivastava" <praan@google.com>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <shuah@kernel.org>, "Vipin Sharma" <vipinsh@google.com>,
 "kexec" <kexec-bounces@lists.infradead.org>
Subject: Re: [PATCH 01/18] liveupdate: Export symbols needed by modules
From: "Pasha Tatashin" <tatashin@kernel.org>
To: "Christoph Hellwig" <hch@infradead.org>, "Pratyush Yadav"
 <pratyush@kernel.org>
X-Mailer: aerc 0.22.0-39-g5d7784875be2
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-2-dmatlack@google.com>
 <aw_GRSQ9qoLhShG4@infradead.org> <DNAF5ARP5PDX.U9IPGTUI5XB0@google.com>
 <axEgAvVcYmO606II@infradead.org> <2vxzzeumtyul.fsf@kernel.org>
 <axwgO_o0CmKt5Tiu@infradead.org>
In-Reply-To: <axwgO_o0CmKt5Tiu@infradead.org>

On Fri Dec 11, 2026 at 11:09 AM EST, Christoph Hellwig wrote:
> On Thu, Dec 03, 2026 at 10:58:26AM +0000, Pratyush Yadav wrote:
>> >> it, since that's how drivers like vfio-pci are expected to preserve
>> >
>> > The main concert is adding it without a real user, which is a complete
>> > no-go.  But even with a user like vfio-pci (which should have been par=
t
>> > of the series) this looks dangerous enough to not be exported globally=
.
>>=20
>> Why do you say it is dangerous? What's so bad with modules being able to
>> register with live update?
>
> That you can now persist arbitrary state for every piece of loadable
> code.  This includes every bit of malware.

As David said, dropping this export from this selftest series and=20
landing it together with users vfio-pci or iommufd makes sense to me.

On the security model, however, exporting these symbols does not weaken=20
the kernel in any way, symbol export visibility is not a security=20
boundary:

1. In kexec (with or without Live Update), there is a chain of trust=20
where the outgoing kernel acts as the bootloader for the next kernel.=20
Once malicious code is running in ring 0 of the outgoing kernel, it can=20
already subvert the next kernel directly. For example, by tampering with=20
the image loaded via kexec_load()/kexec_file_load() regardless of=20
whether LUO symbols are exported. Keeping untrusted modules out must be=20
enforced at module-load time (module signing / lockdown), not via symbol=20
exports.

2. Registering a LUO file handler does not allow a module to=20
persist itself or arbitrary state across kexec. LUO does=20
not preserve or load kernel modules; it only passes serialized state for=20
specific file descriptors when a process holding a LUO session fd=20
explicitly requests preservation, where only a privileged agent with=20
access to /dev/liveupdate can create sessions and decide which processes=20
to delegate a session fd to. On the incoming kernel,=20
nothing is restored unless the new kernel independently loads a handler=20
for the matching compatible string and userspace explicitly retrieves=20
the session and its file descriptors.

Buttom line: don't load untrusted code into ring 0.

--=20
Pasha
